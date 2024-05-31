import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../../common_view/common_scaffold.dart';
import '../../../../../common_view/paged_view/common_paged_list_view.dart';
import '../../../../../common_view/paged_view/controller/common_paging_controller.dart';
import '../../../../../common_view/shimmer/rounded_rectangle_shimmer.dart';
import '../../../../../common_view/shimmer/shimmer_loading.dart';
import '../../../../app.dart';
import '../../communities_invitations/widgets/item_community_Invitation_view.dart';

@RoutePage()
class MyRequestsCommunitiesBodyView extends StatefulWidget {
  const MyRequestsCommunitiesBodyView({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyRequestsCommunitiesBodyViewState();
  }
}

class _MyRequestsCommunitiesBodyViewState extends BasePageState<
    MyRequestsCommunitiesBodyView, MyRequestsCommunitiesBloc> {
  late final _pagingController =
      CommonPagingController<RequestsCommunityEntity>()..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const MyRequestsCommunitiesPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const MyRequestsCommunitiesLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<MyRequestsCommunitiesBloc, MyRequestsCommunitiesState>(
          listenWhen: (previous, current) =>
              previous.requests != current.requests,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.requests);
          },
        ),
        BlocListener<MyRequestsCommunitiesBloc, MyRequestsCommunitiesState>(
          listenWhen: (previous, current) =>
              previous.loadRequestException != current.loadRequestException,
          listener: (context, state) {
            _pagingController.error = state.loadRequestException;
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
        child:
            BlocBuilder<MyRequestsCommunitiesBloc, MyRequestsCommunitiesState>(
          buildWhen: (previous, current) =>
              previous.loadRequestException != current.loadRequestException ||
              previous.isShimmerLoading != current.isShimmerLoading,
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () {
                final completer = Completer<void>();
                bloc.add(
                    MyRequestsCommunitiesPageRefreshed(completer: completer));
                return completer.future;
              },
              child: state.isShimmerLoading
                  ? const _ListViewLoader()
                  : CommonPagedListView<RequestsCommunityEntity>(
                      noItemsFoundIndicator: Center(
                        child: Text(
                            S.current
                                .my_communities_my_requests_empty_title_label,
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
                            isLoading: state
                                .isShimmerLoading,
                            loadingWidget: const _LoadingItem(),
                            child: ItemCommunityInvitationView(
                                requestsCommunityEntity: item,
                                menuAction: () async {
                                  await navigator.showDialog(
                                    AppPopupInfo.confirmDialog(
                                      message: S.current.request_sent_title,
                                      onPressed: Func0(() async {
                                        bloc.add(CancelJoinRequestButtonPressed(
                                            requestId: item.id));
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
        ),
      ),
    );
  }
}

class _LoadingItem extends StatelessWidget {
  const _LoadingItem();

  @override
  Widget build(BuildContext context) {
    return RounedRectangleShimmer(
      width: double.infinity,
      height: Dimens.d60.responsive(),
    );
  }
}

class _ListViewLoader extends StatelessWidget {
  const _ListViewLoader();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: UiConstants.shimmerItemCount,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Dimens.d8.responsive(),
          vertical: Dimens.d4.responsive(),
        ),
        child: const ShimmerLoading(
          loadingWidget: _LoadingItem(),
          isLoading: true,
          child: _LoadingItem(),
        ),
      ),
    );
  }
}
