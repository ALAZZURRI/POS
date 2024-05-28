import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../../app.dart';

class VerifyOtpForm extends StatefulWidget {
  final String email;

  const VerifyOtpForm({required this.email, super.key});

  @override
  State<StatefulWidget> createState() {
    return _VerifyOtpFormState();
  }
}

class _VerifyOtpFormState extends BasePageState<VerifyOtpForm, VerifyOtpBloc> {
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey();

  @override
  Widget buildPage(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Form(
        key: globalKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPinput(),
            const Spacer(
              flex: 1,
            ),
            _buildButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPinput() => Center(
          child: Pinput(
        length: 6,
        autofocus: true,
        keyboardType: TextInputType.number,
        useNativeKeyboard: true,
        closeKeyboardWhenCompleted: true,
        pinAnimationType: PinAnimationType.fade,
        onChanged: (pin) => {bloc.add(OtpTextChanged(otp: pin))},
      ));

  Widget _buildButton() => FilledButton(
        style: ElevatedButton.styleFrom(
          minimumSize: Size.fromHeight(Dimens.d40.responsive()),
        ),
        onPressed: () {
          if (globalKey.currentState!.validate()) {
            _verifyOtp();
          }
        },
        child: Text(
          S.current.verify_account_title,
          style: AppTextStyles.s14w400Secondary(),
        ),
      );

  _verifyOtp() async {
    print("=============" + widget.email);
    bloc.add(VerifyOtpButtonPressed(email: widget.email));
  }
}
