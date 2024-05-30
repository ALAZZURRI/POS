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
import 'item_post_view.dart';

class MyPostsListBodyView extends StatefulWidget {
  const MyPostsListBodyView({required this.userId, super.key});

  final String userId;

  @override
  State<StatefulWidget> createState() {
    return _MyPostsListBodyViewState();
  }
}

class _MyPostsListBodyViewState
    extends BasePageState<MyPostsListBodyView, MyPostsListBloc> {
  late final _pagingController = CommonPagingController<PostEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(MyPostsListPageInitiated(id: widget.userId));
    _pagingController.listen(
      onLoadMore: () => bloc.add(MyPostsListLoadMore(id: widget.userId)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<MyPostsListBloc, MyPostsListState>(
          listenWhen: (previous, current) => previous.posts != current.posts,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.posts);
          },
        ),
        BlocListener<MyPostsListBloc, MyPostsListState>(
          listenWhen: (previous, current) =>
              previous.loadPostsException != current.loadPostsException,
          listener: (context, state) {
            _pagingController.error = state.loadPostsException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<MyPostsListBloc, MyPostsListState>(
      buildWhen: (previous, current) =>
          previous.posts != current.posts ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return _buildRefreshIndicator(state);
      },
    );
  }

  Widget _buildRefreshIndicator(MyPostsListState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(MyPostsListPageRefreshed(
              completer: completer, id: widget.userId));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(MyPostsListState state) =>
      CommonPagedListView<PostEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.posts_empty_title_label,
          icon: Icons.group,
        ),
        firstPageErrorIndicator: EmptyWidget(
          message: S.current.posts_empty_title_label,
          icon: Icons.group,
        ),
        pagingController: _pagingController,
        itemBuilder: (context, post, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimens.d8.responsive(),
              vertical: Dimens.d4.responsive(),
            ),
            child: ShimmerLoading(
              isLoading: state.isShimmerLoading,
              loadingWidget: const LoadingItem(),
              child: ItemPostView(
                postEntity: post,
                onLikePressed: (){
                  // bloc.add()
                },
              ),
            ),
          );
        },
      );
}
