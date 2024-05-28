import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../../../common_view/list_view_loader.dart';
import '../../../../common_view/loading_item.dart';
import '../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../common_view/shimmer/shimmer_loading.dart';
import '../bloc/communities_invitations_event.dart';
import '../bloc/communities_invitations_state.dart';

@RoutePage()
class CommunitiesInvitationsScreen extends StatefulWidget {
  const CommunitiesInvitationsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CommunitiesInvitationsScreenState();
  }
}

class _CommunitiesInvitationsScreenState extends BasePageState<
    CommunitiesInvitationsScreen, CommunitiesInvitationsBloc> {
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
    return CommonScaffold(
      body: SafeArea(
        child: BlocBuilder<CommunitiesInvitationsBloc,
            CommunitiesInvitationsState>(
          buildWhen: (previous, current) =>
              previous.invitations != current.invitations ||
              previous.isShimmerLoading != current.isShimmerLoading,
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () {
                final completer = Completer<void>();
                bloc.add(
                    CommunitiesInvitationsPageRefreshed(completer: completer));
                return completer.future;
              },
              child: state.isShimmerLoading
                  ? const ListViewLoader()
                  : CommonPagedListView<RequestsCommunityEntity>(
                      noItemsFoundIndicator: Center(
                        child: Text(S.current.events_empty_title_label,
                            style: const TextStyle(fontSize: 16)),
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
                            child: Text(community.communityName),
                          ),
                        );
                      },
                    ),
            );
          },
        ),
      ),
    );
  }
}
