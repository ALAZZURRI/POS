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

class CommunitiesBodyView extends StatefulWidget {
  const CommunitiesBodyView({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CommunitiesBodyViewState();
  }
}

class _CommunitiesBodyViewState
    extends BasePageState<CommunitiesBodyView, CommunitiesListBloc> {
  late final _pagingController = CommonPagingController<CommunityEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const CommunitiesListPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const CommunitiesLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CommunitiesListBloc, CommunitiesListState>(
          listenWhen: (previous, current) =>
              previous.communities != current.communities,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.communities);
          },
        ),
        BlocListener<CommunitiesListBloc, CommunitiesListState>(
          listenWhen: (previous, current) =>
              previous.loadCommunitiessException !=
              current.loadCommunitiessException,
          listener: (context, state) {
            _pagingController.error = state.loadCommunitiessException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<CommunitiesListBloc, CommunitiesListState>(
      buildWhen: (previous, current) =>
          previous.communities != current.communities ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return _buildRefreshIndicator(state);
      },
    );
  }

  Widget _buildRefreshIndicator(CommunitiesListState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(CommunitiesListPageRefreshed(completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(CommunitiesListState state) =>
      CommonPagedListView<CommunityEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.events_empty_title_label,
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
