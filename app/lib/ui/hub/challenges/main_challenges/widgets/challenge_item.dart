import 'package:flutter/material.dart';

import '../../../../../app.dart';

class ChallengeItem extends StatelessWidget {
  final VoidCallback? onTapCallback;
  final String title;
  final String subtitle;
  final bool isJoined;
  final Color iconColor;

  const ChallengeItem({
    required this.title,
    required this.subtitle,
    required this.iconColor,
    this.onTapCallback,
    this.isJoined = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
        side: const BorderSide(color: AppColors.grey),
      ),
      surfaceTintColor: AppColors.white,
      child: ListTile(
        onTap: onTapCallback,
        leading: _buildIcon(),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: isJoined ? _buildTrailing() : null,
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
        color: iconColor.withOpacity(0.4),
      ),
      padding: EdgeInsets.all(Dimens.d16.responsive()),
      child: Icon(Icons.code, color: iconColor),
    );
  }

  Widget _buildTrailing() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cyanColor,
        borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
      ),
      child: Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Text(S.current.joined_label),
      ),
    );
  }
}
