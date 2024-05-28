import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app.dart';
import '../../../common_view/text_input.dart';

class ForgetPasswordForm extends StatefulWidget {
  const ForgetPasswordForm({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ForgetPasswordFormState();
  }
}

class _ForgetPasswordFormState
    extends BasePageState<ForgetPasswordForm, ForgotPasswordBloc> {
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey();

  @override
  Widget buildPage(BuildContext context) {
    return BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
        listenWhen: (previous, current) => previous != current,
        listener: (context, state) {
          // if (state.isVerifyToken) {
          //   navigator.popAndPush(const AppRouteInfo.verifyAccount());
          // }
        },
        child: Padding(
          padding: EdgeInsets.all(Dimens.d8.responsive()),
          child: Form(
            key: globalKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildEmailTextFormField(),
                const Expanded(child: SizedBox()),
                _buildButton(),
              ],
            ),
          ),
        ));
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

  Widget _buildButton() => FilledButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(40),
        ),
        onPressed: () {
          if (globalKey.currentState!.validate()) {
            _forgetPassword();
          }
        },
        child: Text(
          S.current.send_reset_instruction_button,
          style: AppTextStyles.s14w400Secondary(),
        ),
      );

  _forgetPassword() async {
    final String email = emailController.text.trim();
    bloc.add(EmailTextForgetPasswordFieldChanged(email: email));
    bloc.add(const ForgotPasswordButtonPressed());
  }
}
