import 'package:domain/src/navigation/app_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:lottie/lottie.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';

class LoginBodyView extends BaseWidget {
  LoginBodyView({
    super.key,
  });
  final LocalAuthentication auth = LocalAuthentication();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 56),
            _buildHeader(),
            _buildTitleText(),
            const LoginForm(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleText() {
    return Text(
      S.current.login_head_title,
      style: AppTextStyles.s24w700Scrim(),
    );
  }

 


}

Widget _buildHeader() {
  return Center(
      child: Image.asset(
    Assets.images.icLogo.path,
    width: AppDimen.current.screenWidth,
    height: Dimens.d248.responsive(),
  ));
}
