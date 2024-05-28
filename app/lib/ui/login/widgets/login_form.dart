import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/custom_spacer.dart';
import '../../../common_view/text_input.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<StatefulWidget> createState() {
    return _LoginFormState();
  }
}

class _LoginFormState extends BasePageState<LoginForm, LoginBloc> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey();

  @override
  Widget buildPage(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: Dimens.d8.responsive(),
          vertical: Dimens.d16.responsive()),
      child: Form(
        key: globalKey,
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildEmailTextFormField(),
              _buildPasswordTextFormField(),
              CustomSpace(
                  type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
              _buildForgetPasswordLabel(),
              CustomSpace(
                  type: SpaceType.vertical,
                  spaceValue: Dimens.d24.responsive()),
              _buildLoginButton(context)
            ]),
      ),
    );
  }

  Widget _buildEmailTextFormField() => Padding(
      padding: EdgeInsets.symmetric(vertical: Dimens.d8.responsive()),
      child: MyTextFormField(
          hintText: S.current.email_hint,
          lable: S.current.email_label,
          keyboardType: TextInputType.emailAddress,
          controller: emailController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.current.requiredField;
            }
            return null;
          },
          maxLines: 1));

  Widget _buildPasswordTextFormField() => Padding(
        padding: EdgeInsets.symmetric(vertical: Dimens.d8.responsive()),
        child: MyTextFormField(
            hintText: S.current.password_hint,
            lable: S.current.password_label,
            keyboardType: TextInputType.visiblePassword,
            controller: passwordController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return S.current.requiredField;
              }
              return null;
            },
            maxLines: 1),
      );

  Widget _buildForgetPasswordLabel() => InkWell(
        onTap: () {
          navigator.push(const AppRouteInfo.forgetPassword());
        },
        child: Text(S.current.forgot_password,
            style: AppTextStyles.s14w700Primary()),
      );

  Widget _buildLoginButton(BuildContext context) => FilledButton(
        style: ElevatedButton.styleFrom(
          minimumSize: Size.fromHeight(Dimens.d42.responsive()),
        ),
        onPressed: () {
          if (globalKey.currentState!.validate()) {
            _login(context);
          }
        },
        child: Text(
          S.current.login_title,
          style: AppTextStyles.s14w400Secondary(),
        ),
      );

  _login(BuildContext context) async {
    final String username = emailController.text.trim();
    final String password = passwordController.text.trim();
    bloc.add(EmailTextFieldChanged(email: username));
    bloc.add(PasswordTextFieldChanged(password: password));
    bloc.add(const LoginButtonPressed());
  }
}
