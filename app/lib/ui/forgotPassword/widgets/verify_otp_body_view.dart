import 'package:flutter/material.dart';

import '../../../app.dart';

class VerifyOtpBodyView extends StatelessWidget {
  final String email;

  const VerifyOtpBodyView({required this.email, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleLabel(),
          _buildSubTitleLabel(),
          Expanded(
              child: VerifyOtpForm(
            email: email,
          )),
        ],
      ),
    );
  }

  Widget _buildTitleLabel() => Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Text(S.current.verify_account_title,
            style: AppTextStyles.s24w700Scrim()),
      );

  Widget _buildSubTitleLabel() => Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Text(
          S.current.verify_account_subtitle,
          style: AppTextStyles.s14w400Scrim(),
        ),
      );
}
