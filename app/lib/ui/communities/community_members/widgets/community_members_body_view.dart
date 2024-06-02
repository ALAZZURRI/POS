import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/empty_widget.dart';
import '../../../../common_view/list_view_loader.dart';
import '../../../../common_view/loading_item.dart';
import '../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../common_view/shimmer/shimmer_loading.dart';
import 'item_community_member.dart';

class CommunityMembersBodyView extends StatefulWidget {
  const CommunityMembersBodyView({required this.communityEntity, super.key});
  final CommunityEntity communityEntity;

  @override
  State<StatefulWidget> createState() {
    return _CommunityMembersBodyViewState();
  }
}

class _CommunityMembersBodyViewState
    extends BasePageState<CommunityMembersBodyView, CommunityMembersBloc> {
  late final _pagingController =
      CommonPagingController<CommunityMembersEntity>()..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    context.read<CommunityMembersBloc>().add(CommunityMembersPageInitiated(
        communityId: widget.communityEntity.communityId));
    _pagingController.listen(
      onLoadMore: () => context.read<CommunityMembersBloc>().add(
          CommunityMembersLoadMore(
              communityId: widget.communityEntity.communityId)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CommunityMembersBloc, CommunityMembersState>(
          listenWhen: (previous, current) =>
              previous.communityMembers != current.communityMembers,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.communityMembers);
          },
        ),
        BlocListener<CommunityMembersBloc, CommunityMembersState>(
          listenWhen: (previous, current) =>
              previous.exception != current.exception,
          listener: (context, state) {
            _pagingController.error = state.exception;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<CommunityMembersBloc, CommunityMembersState>(
      buildWhen: (previous, current) =>
          previous.communityMembers != current.communityMembers ||
          previous.isLoading != current.isLoading,
      builder: (context, state) {
        return _buildRefreshIndicator(state);
      },
    );
  }

  Widget _buildRefreshIndicator(CommunityMembersState state) =>
      RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(CommunityMembersPageRefreshed(
              completer: completer,
              communityId: widget.communityEntity.communityId));
          return completer.future;
        },
        child: state.isLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(CommunityMembersState state) =>
      CommonPagedListView<CommunityMembersEntity>(
        noItemsFoundIndicator: EmptyWidget(
          message: S.current.community_members_empty_title_label,
          icon: Icons.person,
        ),
        firstPageErrorIndicator: EmptyWidget(
          message: S.current.community_members_empty_title_label,
          icon: Icons.person,
        ),
        pagingController: _pagingController,
        itemBuilder: (context, communityMembersEntity, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimens.d8.responsive(),
              vertical: Dimens.d4.responsive(),
            ),
            child: ShimmerLoading(
              isLoading: state.isLoading,
              loadingWidget: const LoadingItem(),
              child: ItemCommunityMember(
                  communityMembersEntity: communityMembersEntity,
                  isOwnerCommunity: widget.communityEntity.isOwnerCommunity,
                  onDeleteMemeber: () async {
                    await showConfirmDialog(
                        S.current.remove_member_from_community_confirm_title,
                        S.current.remove_member_from_community_confirm_desc,
                        S.current.delete_label, () {
                      bloc.add(DeleteMemeberFromCommunityButtonPressed(
                          communityId: widget.communityEntity.communityId,
                          userId: communityMembersEntity.userId));
                      _pagingController.removeItemAt(index);
                    }, null);

                    ;
                  }),
            ),
          );
        },
      );
}
