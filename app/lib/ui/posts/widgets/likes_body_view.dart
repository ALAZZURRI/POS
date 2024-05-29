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
import 'Item_like_view.dart';

class LikesBodyView extends StatefulWidget {
  const LikesBodyView({required this.postId, super.key});

  final String postId;

  @override
  State<StatefulWidget> createState() {
    return _LikesBodyViewState();
  }
}

class _LikesBodyViewState extends BasePageState<LikesBodyView, LikesBloc> {
  late final _pagingController = CommonPagingController<LikeEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(LikesPageInitiated(postId: widget.postId));
    _pagingController.listen(
      onLoadMore: () => bloc.add(LikesLoadMore(postId: widget.postId)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<LikesBloc, LikesState>(
          listenWhen: (previous, current) => previous.likes != current.likes,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.likes);
          },
        ),
        BlocListener<LikesBloc, LikesState>(
          listenWhen: (previous, current) =>
              previous.loadLikesException != current.loadLikesException,
          listener: (context, state) {
            _pagingController.error = state.loadLikesException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<LikesBloc, LikesState>(
      buildWhen: (previous, current) =>
          previous.likes != current.likes ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        // LikeController.text = state.LikeContent;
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
          ],
        );
      },
    );
  }

  Widget _buildRefreshIndicator(LikesState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(LikesPageRefreshed(postId: '', completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(LikesState state) =>
      CommonPagedListView<LikeEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.comments_label,
          icon: Icons.event,
        ),
        firstPageErrorIndicator: EmptyWidget(
          message: S.current.comments_label,
          icon: Icons.event,
        ),
        pagingController: _pagingController,
        itemBuilder: (context, like, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimens.d8.responsive(),
              vertical: Dimens.d4.responsive(),
            ),
            child: ShimmerLoading(
              isLoading: state.isShimmerLoading,
              loadingWidget: const LoadingItem(),
              child: ItemLikeView(
                entity: like,
              ),
            ),
          );
        },
      );
}
