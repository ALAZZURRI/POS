import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/custom_section_child_view.dart';
import '../../../common_view/custom_sliver_app_bar.dart';
import '../../../common_view/custom_sliver_grid.dart';
import '../../../common_view/custom_spacer.dart';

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
          if (!widget.communityEntity.isOwnerCommunity) _buildJoinButton(),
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
          '${UrlConstants.imageBaseUrl}${widget.communityEntity.coverImageName}',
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
            _buildSectionTitle(),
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
    return CustomSliverGrid(
      size: widget.communityEntity.communityMembers.length,
      onTap: (int index) {},
      builder: (int index) {
        final item = widget.communityEntity.communityMembers[index];
        return MemberGridItem(
          imageUrl: '${UrlConstants.imageBaseUrl}${item.userImage}',
          title: item.userName!,
        ); // Replace this with your dynamic child widget logic
      },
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
            if (!widget.communityEntity.isJoined) {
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

  Widget _buildSectionTitle() {
    return Row(
      children: [
        Text(
          S.current.members_label,
          style: AppTextStyles.s16w700Scrim(),
        ),
        const Spacer(),
        InkWell(
          onTap: () {
            navigator
                .push(AppRouteInfo.communityMembers(widget.communityEntity));
          },
          child: Text(
            S.current.see_all_label,
            style: AppTextStyles.s14w700Scrim(),
          ),
        )
      ],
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
