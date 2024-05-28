import 'package:flutter/material.dart';

import '../../../app.dart';

class ForgetPasswordBodyView extends StatelessWidget {
  const ForgetPasswordBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleTextLabel(),
          _buildSubTitelLabel(),
          const Expanded(child: ForgetPasswordForm()),
        ],
      ),
    );
  }

  Widget _buildTitleTextLabel() {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Text(
        S.current.forgot_password,
        style: AppTextStyles.s24w700Scrim(),
      ),
    );
  }

  Widget _buildSubTitelLabel() {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Text(
        S.current.forget_password_subtitle,
        style: AppTextStyles.s14w400Scrim(),
      ),
    );
  }
}
