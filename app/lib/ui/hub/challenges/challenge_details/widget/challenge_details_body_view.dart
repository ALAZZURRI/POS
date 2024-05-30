import 'package:flutter/material.dart';

import '../../../../../app.dart';
import '../../../../../common_view/custom_button_rouned.dart';
import '../../../../../common_view/custom_divider.dart';
import '../../../../../common_view/custom_section_child_view.dart';
import '../../../../../common_view/custom_sliver_app_bar.dart';
import '../../../../../common_view/custom_sliver_grid.dart';
import '../../../../../common_view/custom_spacer.dart';
import '../../widget/award_item.dart';

class ChallengeDetailsBodyView extends StatelessWidget {
  const ChallengeDetailsBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.white,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            _buildChallengeDetailsAppBar('Donate Blood'),
            _buildChallengeDetailsContent(),
            _buildChallengersList(),
            _buildButton(
                S.current.challenge_accepted, AppColors.challengesColor),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengeDetailsAppBar(String title) {
    return CustomSliverAppBar(
      mode: SliverAppBarMode.image,
      title: title,
      backgroundColor: AppColors.challengesColor,
      coverImageUrl:
          'https://images.unsplash.com/photo-1526047932273-341f2a7631f9?q=80&w=2080&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    );
  }

  Widget _buildChallengeDetailsContent() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(Dimens.d8.responsive()),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: _buildChallengeDetails('Donate Blood'),
                  ),
                  _buildJoinStatusChip(),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(Dimens.d8.responsive()),
              child: CustomDivider(
                axis: DividerAxis.vertical,
              ),
            ),
            _buildVerticalSpacer(Dimens.d8.responsive()),
            _buildOwnerView(),
            _buildVerticalSpacer(Dimens.d16.responsive()),
            _buildDescription(
              'Enjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchase. Read More...',
            ),
            _buildVerticalSpacer(Dimens.d24.responsive()),
            _buildAwardsList(),
            _buildSectionTitle(S.current.challengers_lable),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengersList() {
    return CustomSliverGrid(
      size: 10,
      onTap: (int index) {},
      builder: (int index) {
        return MemberGridItem(
          imageUrl: 'https://i.pravatar.cc/150?img=$index',
          title: 'Ahmad dsdsdsdsds',
        ); // Replace this with your dynamic child widget logic
      },
    );
  }

  Widget _buildButton(String title, Color backgroundColor) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: CustomButtonRouned(
          title: title,
          backgroundColor: backgroundColor,
          onPressed: () {},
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

  Widget _buildDescription(String text) {
    return CustomSectionChildView(
      title: S.current.challenge_description_label,
      child: Text(
        text,
        style: AppTextStyles.s14w400Scrim(),
      ),
    );
  }

  Widget _buildChallengeDetails(String title) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.s24w700Scrim(),
        ),
        CustomSpace(
          type: SpaceType.horizontal,
          spaceValue: Dimens.d8.responsive(),
        ),
        _buildChallengeMetadata(),
      ],
    );
  }

  Widget _buildChallengeMetadata() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildAvatar(),
        CustomSpace(
          type: SpaceType.horizontal,
          spaceValue: Dimens.d8.responsive(),
        ),
        const Text('Social'),
        Text(' · ', style: AppTextStyles.s18w700Primary()),
        const Text('1/10/2024'),
        Text(' · ', style: AppTextStyles.s18w700Primary()),
        const Text('Completed'),
      ],
    );
  }

  Widget _buildAvatar() {
    return Image.network(
      'https://i.pravatar.cc/150?img=5',
      width: Dimens.d24.responsive(),
      height: Dimens.d24.responsive(),
    );
  }

  Widget _buildJoinStatusChip() {
    return Chip(
      backgroundColor: AppColors.cyanColor,
      side: const BorderSide(style: BorderStyle.none),
      label: Text(
        S.current.joined_label,
        style: AppTextStyles.s14w700Secondary(),
      ),
    );
  }

  Widget _buildAwardsList() {
    return CustomSectionChildView(
        title: S.current.awards_label,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: AwardItem(
                    title: S.current.TOP_1_lable,
                    subtitle: S.current.select_award_lable,
                    cardColor: AppColors.gold,
                    onTapCallback: () {},
                  ),
                ),
                Expanded(
                  child: AwardItem(
                    title: S.current.TOP_2_lable,
                    subtitle: S.current.select_award_lable,
                    cardColor: AppColors.silver,
                    onTapCallback: () {},
                  ),
                ),
                Expanded(
                  child: AwardItem(
                    title: S.current.TOP_3_lable,
                    subtitle: S.current.select_award_lable,
                    cardColor: AppColors.bronze,
                    onTapCallback: () {},
                  ),
                )
              ],
            ),
            CustomSpace(
                type: SpaceType.verticalSpace,
                spaceValue: Dimens.d16.responsive()),
          ],
        ));
  }

  Widget _buildOwnerView() {
    return CommunityOwnerView(
      ownerName: 'Ahmad Rahahleh',
      imageUrl: 'https://i.pravatar.cc/150?img=5',
    );
  }
}
