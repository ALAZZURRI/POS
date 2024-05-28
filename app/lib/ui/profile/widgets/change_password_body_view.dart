import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/text_input.dart';

class ChangePasswordBodyView extends StatelessWidget {
  const ChangePasswordBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ChangePasswordForm(),
          ],
        ),
      ),
    );
  }
}

class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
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
                    controller: passwordController,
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
                if (globalKey.currentState!.validate()) {}
              },
              child: Text(S.current.change_password_label),
            ),
          ],
        ),
      ),
    );
  }
}
