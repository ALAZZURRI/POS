import 'package:flutter/material.dart';

import '../../../../../app.dart';

class ChallengesAppBar extends StatelessWidget {
  const ChallengesAppBar({
    required this.title,
    required this.myChallengesPressed,
    required this.myParticipationsPressed,
    super.key,
  });

  final String title;
  final VoidCallback myChallengesPressed;
  final VoidCallback myParticipationsPressed;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: Dimens.d256.responsive(),
      backgroundColor: AppColors.white,
      elevation: 0.0,
      floating: true,
      pinned: true,
      stretch: true,
      flexibleSpace: _buildFlexibleSpace(context),
    );
  }

  Widget _buildFlexibleSpace(BuildContext context) {
    return FlexibleSpaceBar(
      stretchModes: const [
        StretchMode.blurBackground,
        StretchMode.zoomBackground,
      ],
      collapseMode: CollapseMode.pin,
      background: _buildFlexibleSpaceBackground(context),
    );
  }

  Widget _buildFlexibleSpaceBackground(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        gradient: AppColors.challengesColorGradient,
      ),
      child: Stack(
        children: [
          _buildImage(),
          _buildPositionedTopContent(),
          _buildPositionedBottomContainer(),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return Positioned(
      right: 0,
      bottom: 0,
      top: Dimens.d8.responsive(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
        child: Image.asset(
          Assets.images.challenges.path,
          fit: BoxFit.contain,
          height: Dimens.d300.responsive(),
          width: Dimens.d200.responsive(),
        ),
      ),
    );
  }

  Widget _buildPositionedTopContent() {
    return Positioned(
      top: Dimens.d64.responsive(),
      left: 0,
      right: 0,
      bottom: Dimens.d16.responsive(),
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Padding(
          padding: EdgeInsets.all(Dimens.d8.responsive()),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: _buildContent(),
              ),
              SizedBox(width: Dimens.d16.responsive()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.s40w700Primary(),
        ),
        Text(
          S.current.challenges_sub_title_label,
          style: AppTextStyles.s16w500Primary(),
        ),
        const SizedBox(
          height: 16,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildButton(
                S.current.my_challenges_title_label, myChallengesPressed),
            _buildButton(S.current.my_participations_title_label,
                myParticipationsPressed),
          ],
        ),
        SizedBox(width: Dimens.d8.responsive()),
      ],
    );
  }

  Widget _buildPositionedBottomContainer() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: Dimens.d24.responsive(),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(Dimens.d40.responsive()),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(String title, VoidCallback onPressed) {
    return ElevatedButton(
      style: null,
      onPressed: onPressed,
      child: Text(title),
    );
  }
}
