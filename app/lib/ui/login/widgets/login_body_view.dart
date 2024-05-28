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
            _buildHeader(),
            _buildTitleText(),
            const LoginForm(),
            _buildDividerWithText(),
            _buildFingerPrintIcon(navigator, auth),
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

  Widget _buildDividerWithText() {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Row(
        children: [
          const Expanded(
            child: Divider(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: Dimens.d8.responsive()),
            child: Text(
              S.current.login_with,
              style: AppTextStyles.s14w700Primary(),
            ),
          ),
          const Expanded(
            child: Divider(),
          ),
        ],
      ),
    );
  }

  Widget _buildFingerPrintIcon(AppNavigator navigator, auth) {
    return InkWell(
      onTap: () async {
        try {
          await auth.authenticate(
              localizedReason: 'Please authenticate to use aspire app');
        } on PlatformException catch (e) {
          navigator.showErrorSnackBar(e.message!);
        }
      },
      child: Center(
        child: Lottie.asset(
          Assets.animation.animationFingerprint,
          height: Dimens.d156.responsive(),
          width: Dimens.d156.responsive(),
        ),
      ),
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
