import 'package:flutter/material.dart';

import '../../../app.dart';

class CreatePasswordBodyView extends StatelessWidget {
  final String email;

  const CreatePasswordBodyView({required this.email, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitelLabel(),
          _buildSubTitelLabel(),
          Expanded(
              child: CreatePasswordForm(
            email: email,
          )),
        ],
      ),
    );
  }

  Widget _buildTitelLabel() => Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Text(
          S.current.create_new_password,
          style: AppTextStyles.s24w700Scrim(),
        ),
      );

  Widget _buildSubTitelLabel() => Padding(
        padding: EdgeInsets.all(Dimens.d8.responsive()),
        child: Text(
          S.current.create_new_password_subtitle,
          style: AppTextStyles.s14w400Scrim(),
        ),
      );
}
