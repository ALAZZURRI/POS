import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/custom_spacer.dart';

class ItemEventDetailsInfoView extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const ItemEventDetailsInfoView({
    required this.title,
    required this.subtitle,
    required this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildInfoCard(),
        _buildHorizontalSpacer(Dimens.d8),
        _buildInfoDetails(),
      ],
    );
  }

  Widget _buildInfoCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
      ),
      child: SizedBox(
        height: Dimens.d48.responsive(),
        width: Dimens.d48.responsive(),
        child: Icon(
          icon,
          size: Dimens.d24.responsive(),
          color: AppColors.current.primaryColor,
        ),
      ),
    );
  }

  Widget _buildHorizontalSpacer(double spaceValue) {
    return CustomSpace(
      type: SpaceType.horizontal,
      spaceValue: spaceValue.responsive(),
    );
  }

  Widget _buildInfoDetails() {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: AppTextStyles.s16w700Scrim(),
          ),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.s14w400Scrim(),
          ),
        ],
      ),
    );
  }
}
