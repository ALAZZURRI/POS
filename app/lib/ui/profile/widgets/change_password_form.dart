import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/text_input.dart';

class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ChangePasswordFormState();
  }
}

class _ChangePasswordFormState
    extends BasePageState<ChangePasswordForm, ChangePasswordBloc> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey();

  @override
  Widget buildPage(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final TextEditingController currentPasswordController =
        TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confimgPasswordController =
        TextEditingController();
    final GlobalKey<FormState> globalKey = GlobalKey();

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Form(
        key: globalKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: MyTextFormField(
                    hintText: S.current.password_hint,
                    lable: S.current.password_label,
                    keyboardType: TextInputType.visiblePassword,
                    controller: currentPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return S.current.requiredField;
                      }
                      return null;
                    },
                    maxLines: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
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
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: MyTextFormField(
                  hintText: S.current.confrim_password_hint,
                  lable: S.current.confrim_password_label,
                  keyboardType: TextInputType.visiblePassword,
                  controller: confimgPasswordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.current.requiredField;
                    }
                    return null;
                  },
                  maxLines: 1),
            ),
            SizedBox(height: screenHeight * 0.02),
            FilledButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(
                    40), // fromHeight use double.infinity as width and 40 is the height
              ),
              onPressed: () {
                if (globalKey.currentState!.validate()) {
                  final String currentPassword =
                      currentPasswordController.text.trim();
                  final String password = passwordController.text.trim();
                  final String confirmPassword =
                      confimgPasswordController.text.trim();

                  bloc.add(CurrentPasswordTextFieldChangedChangePasswordEvent(
                      currentPassword: currentPassword));
                  bloc.add(PasswordTextFieldChangedChangePasswordEvent(
                      password: password));
                  bloc.add(ConfirmPasswordTextFieldChangedChangePasswordEvent(
                      confirmPassword: confirmPassword));
                  bloc.add(const ChnagePasswordButtonPressed());
                }
              },
              child: Text(S.current.change_password_label),
            ),
          ],
        ),
      ),
    );
  }
}
