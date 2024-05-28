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

class MyCommunitiesBodyView extends StatefulWidget {
  const MyCommunitiesBodyView({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyCommunitiesBodyViewState();
  }
}

class _MyCommunitiesBodyViewState
    extends BasePageState<MyCommunitiesBodyView, MyCommunitiesBloc> {
  late final _pagingController = CommonPagingController<CommunityEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const MyCommunitiesPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const MyCommunitiesLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<MyCommunitiesBloc, MyCommunitiesState>(
          listenWhen: (previous, current) =>
              previous.communities != current.communities,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.communities);
          },
        ),
        BlocListener<MyCommunitiesBloc, MyCommunitiesState>(
          listenWhen: (previous, current) =>
              previous.loadMyCommunitiessException !=
              current.loadMyCommunitiessException,
          listener: (context, state) {
            _pagingController.error = state.loadMyCommunitiessException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<MyCommunitiesBloc, MyCommunitiesState>(
      buildWhen: (previous, current) =>
          previous.communities != current.communities ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return _buildRefreshIndicator(state);
      },
    );
  }

  Widget _buildRefreshIndicator(MyCommunitiesState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(MyCommunitiesPageRefreshed(completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(MyCommunitiesState state) =>
      CommonPagedListView<CommunityEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.communities_empty_title_label,
          icon: Icons.group,
        ),
        firstPageErrorIndicator: EmptyWidget(
          message: S.current.communities_empty_title_label,
          icon: Icons.group,
        ),
        pagingController: _pagingController,
        itemBuilder: (context, community, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimens.d8.responsive(),
              vertical: Dimens.d4.responsive(),
            ),
            child: ShimmerLoading(
              isLoading: state.isShimmerLoading,
              loadingWidget: const LoadingItem(),
              child: ItemCommunityView(communityEntity: community),
            ),
          );
        },
      );
}
