import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../common_view/shimmer/shimmer_loading.dart';
import '../../../common_view/empty_widget.dart';
import '../../../common_view/list_view_loader.dart';
import '../../../common_view/loading_item.dart';

class CommunitiesBodyView extends StatelessWidget {
  final CommunitiesListState state;
  final CommonPagingController<CommunityEntity> pagingController;
  final CommunitiesListBloc bloc;

  const CommunitiesBodyView({
    required this.state,
    required this.pagingController,
    required this.bloc,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        final completer = Completer<void>();
        bloc.add(CommunitiesListPageRefreshed(completer: completer));
        return completer.future;
      },
      child: state.isShimmerLoading
          ? const ListViewLoader()
          : CommonPagedListView<CommunityEntity>(
              noItemsFoundIndicator: EmptyWidget(
                message: S.current.events_empty_title_label,
                icon: Icons.group,
              ),
              firstPageErrorIndicator: EmptyWidget(
                message: S.current.communities_empty_title_label,
                icon: Icons.group,
              ),
              pagingController: pagingController,
              itemBuilder: (context, community, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimens.d8.responsive(),
                    vertical: Dimens.d4.responsive(),
                  ),
                  child: ShimmerLoading(
                    isLoading: state.isShimmerLoading,
                    loadingWidget: const LoadingItem(),
                    child: InkWell(
                      onLongPress: () {
                        bloc.add(const CommunitiesListPageInitiated());
                      },
                      child: ItemCommunityView(communityEntity: community),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
