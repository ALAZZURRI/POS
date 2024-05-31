import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../../app.dart';
import '../../../../../common_view/list_view_loader.dart';
import '../../../../../common_view/loading_item.dart';
import '../../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../../common_view/shimmer/shimmer_loading.dart';
import '../bloc/communities_invitations_event.dart';
import '../bloc/communities_invitations_state.dart';
import 'item_community_Invitation_view.dart';

@RoutePage()
class CommunitiesInvitationsBodyView extends StatefulWidget {
  const CommunitiesInvitationsBodyView({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CommunitiesInvitationsBodyViewState();
  }
}

class _CommunitiesInvitationsBodyViewState extends BasePageState<
    CommunitiesInvitationsBodyView, CommunitiesInvitationsBloc> {
  late final _pagingController =
      CommonPagingController<RequestsCommunityEntity>()..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const CommunitiesInvitationsPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const CommunitiesInvitationsLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CommunitiesInvitationsBloc, CommunitiesInvitationsState>(
          listenWhen: (previous, current) =>
              previous.invitations != current.invitations,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.invitations);
          },
        ),
        BlocListener<CommunitiesInvitationsBloc, CommunitiesInvitationsState>(
          listenWhen: (previous, current) =>
              previous.loadInvitationsException !=
              current.loadInvitationsException,
          listener: (context, state) {
            _pagingController.error = state.loadInvitationsException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<CommunitiesInvitationsBloc, CommunitiesInvitationsState>(
      buildWhen: (previous, current) =>
          previous.invitations != current.invitations ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () {
            final completer = Completer<void>();
            bloc.add(CommunitiesInvitationsPageRefreshed(completer: completer));
            return completer.future;
          },
          child: state.isShimmerLoading
              ? const ListViewLoader()
              : CommonPagedListView<RequestsCommunityEntity>(
                  noItemsFoundIndicator: Center(
                    child: Text(S.current.communities_invitations_label,
                        style: const TextStyle(fontSize: 16)),
                  ),
                  
                  pagingController: _pagingController,
                  itemBuilder: (context, item, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimens.d8.responsive(),
                        vertical: Dimens.d4.responsive(),
                      ),
                      child: ShimmerLoading(
                        isLoading: state.isShimmerLoading,
                        loadingWidget: const LoadingItem(),
                        child: ItemCommunityInvitationView(
                            requestsCommunityEntity: item,
                            menuAction: () async {
                              await navigator.showDialog(
                                AppPopupInfo.requestActionsBottmSheet(
                                  onRejectPressed: Func0(() async {
                                    bloc.add(ReviewRequestButtonPressed(
                                        requestId: item.id,
                                        requestStatusId: 2));
                                    _pagingController.updateItemAt(
                                        index, item.copyWith(status: 2));
                                  }),
                                  onApprovalPressed: Func0(() async {
                                    bloc.add(ReviewRequestButtonPressed(
                                        requestId: item.id,
                                        requestStatusId: 1));
                                    _pagingController.updateItemAt(
                                        index, item.copyWith(status: 2));
                                  }),
                                ),
                              );
                            }),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
