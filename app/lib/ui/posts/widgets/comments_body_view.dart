import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../common_view/shimmer/shimmer_loading.dart';
import '../../../common_view/empty_widget.dart';
import '../../../common_view/list_view_loader.dart';
import '../../../common_view/loading_item.dart';

class CommentsBodyView extends StatefulWidget {
  const CommentsBodyView({required this.postId, super.key});

  final String postId;

  @override
  State<StatefulWidget> createState() {
    return _CommentsBodyViewState();
  }
}

class _CommentsBodyViewState
    extends BasePageState<CommentsBodyView, CommentsBloc> {
  late final _pagingController = CommonPagingController<CommentEntity>()
    ..disposeBy(disposeBag);

  final TextEditingController commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    bloc.add(CommentsPageInitiated(postId: widget.postId));
    _pagingController.listen(
      onLoadMore: () => bloc.add(CommentsLoadMore(postId: widget.postId)),
    );
    commentController.addListener(() {
      final text = commentController.text;
      context
          .read<CommentsBloc>()
          .add(CommentContentTextFieldChanged(commentContent: text));
    });
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CommentsBloc, CommentsState>(
          listenWhen: (previous, current) =>
              previous.comments != current.comments,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.comments);
          },
        ),
        BlocListener<CommentsBloc, CommentsState>(
          listenWhen: (previous, current) =>
              previous.exception != current.exception,
          listener: (context, state) {
            _pagingController.error = state.exception;
          },
        ),
        BlocListener<CommentsBloc, CommentsState>(
          listenWhen: (previous, current) =>
              previous.commentContent != current.commentContent,
          listener: (context, state) {
            commentController.text = state.commentContent;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<CommentsBloc, CommentsState>(
      buildWhen: (previous, current) =>
          previous.comments != current.comments ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        // commentController.text = state.commentContent;
        return Column(
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              automaticallyImplyLeading: false,
              title: Text(S.current.comments_label),
            ),
            Expanded(
              child: _buildRefreshIndicator(state),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.colorScheme.tertiary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30.0),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    const SizedBox(width: 8.0),
                    Expanded(
                      child: TextField(
                        onChanged: (value) {
                          bloc.add(CommentContentTextFieldChanged(
                              commentContent: value));
                        },
                        controller: commentController,
                        decoration: InputDecoration(
                          hintText: S.current.write_comment_hint,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    InkWell(
                        onTap: () {
                          context.read<CommentsBloc>().add(
                              AddCommentButtonPressed(
                                  postId: widget.postId, userId: ''));
                        },
                        child: const Icon(Icons.send)),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRefreshIndicator(CommentsState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(CommentsPageRefreshed(postId: '', completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(CommentsState state) =>
      CommonPagedListView<CommentEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.comments_label,
          icon: Icons.event,
        ),
        firstPageErrorIndicator: EmptyWidget(
          message: S.current.comments_label,
          icon: Icons.event,
        ),
        pagingController: _pagingController,
        itemBuilder: (context, comment, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimens.d8.responsive(),
              vertical: Dimens.d4.responsive(),
            ),
            child: ShimmerLoading(
              isLoading: state.isShimmerLoading,
              loadingWidget: const LoadingItem(),
              child: ItemCommentView(
                commentEntity: comment,
                onAddCommentCallback: (comment) {
                  bloc.add(AddCommentButtonPressed(
                      postId: widget.postId, userId: ''));
                },
              ),
            ),
          );
        },
      );
}
