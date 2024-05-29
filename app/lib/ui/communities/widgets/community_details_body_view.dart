import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/custom_section_child_view.dart';
import '../../../common_view/custom_sliver_app_bar.dart';
import '../../../common_view/custom_spacer.dart';
import '../../../common_view/paged_view/common_paged_sliver_grid.dart';
import '../../../common_view/paged_view/controller/common_paging_controller.dart';

class CommunityDetailsBodyView extends StatefulWidget {
  const CommunityDetailsBodyView({required this.communityEntity, super.key});

  final CommunityEntity communityEntity;

  @override
  State<StatefulWidget> createState() {
    return _CommunityDetailsBodyViewState();
  }
}

class _CommunityDetailsBodyViewState
    extends BasePageState<CommunityDetailsBodyView, CommunityDetailsBloc> {
  late final _pagingController =
      CommonPagingController<CommunityMembersEntity>()..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(CommunityDetailsPageInitiated(
        communityId: widget.communityEntity.communityId));
    _pagingController.listen(
      onLoadMore: () => bloc.add(CommunityMembersLoadMore(
          communityId: widget.communityEntity.communityId)),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CommunityDetailsBloc, CommunityDetailsState>(
          listenWhen: (previous, current) {
            return previous.communityMembers != current.communityMembers;
          },
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.communityMembers);
          },
        ),
        BlocListener<CommunityDetailsBloc, CommunityDetailsState>(
          listenWhen: (previous, current) =>
              previous.loadCommunityMembersException !=
              current.loadCommunityMembersException,
          listener: (context, state) {
            _pagingController.error = state.loadCommunityMembersException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: <Widget>[
          _buildCommunityDetailsAppBar(widget.communityEntity.title),
          _buildCommunityDetailsContent(),
          _buildMembersList(),
          _buildJoinButton(),
        ],
      ),
    );
  }

  Widget _buildCommunityDetailsAppBar(String title) {
    return CustomSliverAppBar(
      mode: SliverAppBarMode.image,
      title: title,
      actions: widget.communityEntity.isOwnerCommunity
          ? [
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {
                  navigator.showModalBottomSheet(
                    AppPopupInfo.communityActionsModalBottmSheet(
                      onAddMemberPressed: Func0(() async {}),
                      onEditCommunityPressed: Func0(() async {
                        await navigator
                            .push(const AppRouteInfo.editCommunity());
                      }),
                      onDeleteCommunityPressed: Func0(() async {
                        bloc.add(const DeleteCommunityButtonPressed());
                      }),
                      onMembersPressed: Func0(() async {
                        await navigator
                            .push(const AppRouteInfo.createCommunity());
                      }),
                    ),
                    useRootNavigator: false,
                    enableDrag: true,
                  );
                },
              )
            ]
          : [],
      coverImageUrl:
          '${UrlConstants.imageBaseUrl}${widget.communityEntity.coverImageUrl}',
    );
  }

  Widget _buildCommunityDetailsContent() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildOwnerView(),
            _buildVerticalSpacer(Dimens.d16.responsive()),
            _buildAbout(
              widget.communityEntity.about,
            ),
            _buildVerticalSpacer(Dimens.d16.responsive()),
            _buildSectionTitle(S.current.members_label),
          ],
        ),
      ),
    );
  }

  Widget _buildAbout(String text) {
    return CustomSectionChildView(
      title: S.current.about_community_label,
      child: Text(
        text,
        style: AppTextStyles.s14w400Scrim(),
      ),
    );
  }

  Widget _buildMembersList() {
    return CommonPagedSliverGrid<CommunityMembersEntity>(
      pagingController: _pagingController,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 0,
        mainAxisSpacing: 0,
        childAspectRatio: 0.80,
      ),
      itemBuilder: (context, item, index) => MemberGridItem(
        imageUrl: '${UrlConstants.imageBaseUrl}${item.userImage}',
        title: item.userName!,
      ),
    );
  }

  Widget _buildJoinButton() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: FilledButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size.fromHeight(Dimens.d40.responsive()),
          ),
          onPressed: () {
            if (widget.communityEntity.isJoined) {
              bloc.add(JoinToCommunityButtonPressed(
                  communityId: widget.communityEntity.communityId));
            } else {
              bloc.add(LeaveFromCommunityButtonPressed(
                  communityId: widget.communityEntity.communityId));
            }
          },
          child: Text(widget.communityEntity.isJoined
              ? S.current.join_label
              : S.current.leave_lable),
        ),
      ),
    );
  }

  Widget _buildVerticalSpacer(double height) {
    return CustomSpace(
        type: SpaceType.vertical, spaceValue: height.responsive());
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.s16w700Scrim(),
    );
  }

  Widget _buildOwnerView() {
    return CommunityOwnerView(
      ownerName: widget.communityEntity.ownerName,
      imageUrl:
          '${UrlConstants.imageBaseUrl}${widget.communityEntity.ownerImage}',
    );
  }
}
