import 'package:flutter/material.dart';
import 'package:flutter_onboard/flutter_onboard.dart';

import '../../../resource/styles/app_text_styles.dart';
import 'size_config.dart';

class OnboardingPage extends StatelessWidget {
  final OnBoardModel content;

  const OnboardingPage({required this.content, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            content.imgUrl,
            height: SizeConfig.blockV! * 35,
          ),
          SizedBox(
            height: SizeConfig.screenH! >= 840 ? 60 : 30,
          ),
          Text(
            content.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.s24w700Primary(),
          ),
          const SizedBox(height: 15),
          Text(
            content.description,
            style: AppTextStyles.s14w400Secondary(),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
