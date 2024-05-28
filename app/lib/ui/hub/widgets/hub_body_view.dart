import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import 'rounded_card_widget.dart';

class HubBodyView extends BaseWidget {
  HubBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _buildBackgroundDecoration(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTitle(),
          _buildSubtitle(),
          const SizedBox(height: 24),
          _buildRoundedCard(
              title: S.current.challenges_title_label,
              subTitle: S.current.challenges_sub_title_label,
              imageUrl: Assets.images.challenges.path,
              backgroundColor: AppColors.challengesColorGradient,
              onPressed: () {
                navigator.push(const AppRouteInfo.challenges());
              }),
          _buildRoundedCard(
              title: S.current.quizzes_title_label,
              subTitle: S.current.quizzes_sub_title_label,
              imageUrl: Assets.images.quizzes.path,
              backgroundColor: AppColors.quizzesColorGradient,
              onPressed: () {
                navigator.push(const AppRouteInfo.quizzes());
              }),
          _buildRoundedCard(
              title: S.current.polls_title_label,
              subTitle: S.current.quizzes_sub_title_label,
              imageUrl: Assets.images.polls.path,
              backgroundColor: AppColors.pollsColorGradient,
              onPressed: () {
                navigator.push(const AppRouteInfo.polls());
              }),
        ],
      ),
    );
  }

  BoxDecoration _buildBackgroundDecoration() {
    return BoxDecoration(
      image: DecorationImage(
        image: AssetImage(
          Assets.images.hubBackground.path,
        ),
        fit: BoxFit.fill,
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      S.current.hub_title_label,
      style: const TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.bold,
        color: Color(0xFFECC19C),
      ),
    );
  }

  Widget _buildSubtitle() {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Text(
        S.current.hub_sub_title_label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white60,
        ),
      ),
    );
  }

  Widget _buildRoundedCard(
      {required String title,
      required String subTitle,
      required String imageUrl,
      required LinearGradient backgroundColor,
      required VoidCallback onPressed}) {
    return RoundedCardWidget(
      title: title,
      subTitle: subTitle,
      imageUrl: imageUrl,
      backgroundColor: backgroundColor,
      onPressed: onPressed,
    );
  }
}
