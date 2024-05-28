import 'package:flutter/material.dart';

import '../app.dart';
import 'custom_spacer.dart';

class CustomSectionChildView extends StatelessWidget {
  const CustomSectionChildView(
      {required this.child, required this.title, super.key});

  final Widget child;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(title),
        _buildVerticalSpacer(Dimens.d8.responsive()),
        child,
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.s16w700Scrim(),
    );
  }

  Widget _buildVerticalSpacer(double height) {
    return CustomSpace(
        type: SpaceType.vertical, spaceValue: height.responsive());
  }
}
