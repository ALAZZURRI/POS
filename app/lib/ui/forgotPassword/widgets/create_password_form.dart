import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/text_input.dart';

class CreatePasswordForm extends StatefulWidget {
  final String email;

  const CreatePasswordForm({required this.email, super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreatePasswordFormState();
  }
}

class _CreatePasswordFormState
    extends BasePageState<CreatePasswordForm, CreatePasswordBloc> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey();

  @override
  Widget buildPage(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Form(
        key: globalKey,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextFormField(
              hintText: S.current.password_hint,
              labelText: S.current.password_label,
              keyboardType: TextInputType.emailAddress,
              controller: passwordController,
            ),
            _buildTextFormField(
              hintText: S.current.confrim_password_hint,
              labelText: S.current.confrim_password_label,
              keyboardType: TextInputType.visiblePassword,
              controller: confirmPasswordController,
            ),
            const Expanded(child: SizedBox()),
            _buildFilledButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required String hintText,
    required String labelText,
    required TextInputType keyboardType,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimens.d8.responsive()),
      child: MyTextFormField(
        hintText: hintText,
        lable: labelText,
        keyboardType: keyboardType,
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return S.current.requiredField;
          }
          return null;
        },
        maxLines: 1,
      ),
    );
  }

  Widget _buildFilledButton(BuildContext context) {
    return FilledButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size.fromHeight(Dimens.d40.responsive()),
      ),
      onPressed: () {
        print('onPressed');

        if (globalKey.currentState!.validate()) {
          _createPassword();
        }
      },
      child: Text(
        S.current.reset_password,
        style: AppTextStyles.s14w400Secondary(),
      ),
    );
  }

  _createPassword() async {
    print('dsasdsadds');
    final String password = passwordController.text.trim();
    final String confirmPassword = confirmPasswordController.text.trim();
    bloc.add(PasswordTextFieldCreatPasswordChanged(password: password));
    bloc.add(ConfirmPasswordTextFieldChanged(password: confirmPassword));
    bloc.add(CreatePasswordButtonPressed(email: widget.email));
  }
}
