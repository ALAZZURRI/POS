import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/custom_spacer.dart';
import '../../../common_view/text_input.dart';

class EditProfileForm extends BaseWidget {
  EditProfileForm({required this.profile, super.key});

  final ProfileEntity profile;

  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    fullnameController.setText(profile.firstName);
    mobileController.setText(profile.phoneNumber);

    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextFormField(
              label: S.current.fullname_label,
              hint: S.current.fullname_hint,
              keyboardType: TextInputType.text,
              controller: fullnameController,
            ),
            _buildTextFormField(
              label: S.current.mobile_label,
              hint: S.current.mobile_hint,
              keyboardType: TextInputType.phone,
              controller: mobileController,
            ),
            _buildTextFormField(
              label: S.current.email_label,
              hint: S.current.email_hint,
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
            ),
            ChipsItems(
              items: profile.interests.map((e) => e.interestName).toList(),
              title: S.current.interests_label,
              isEditMode: false,
              callback: () {
        
                final result =  awakt navigator
                    .push(AppRouteInfo.editInterests(profile.interests)).;


                print('============${  result}');
              },
            ),
            CustomSpace(
                type: SpaceType.vertical, spaceValue: Dimens.d8.responsive()),
            ChipsItems(
              items: profile.skillls.map((e) => e.skillName).toList(),
              title: S.current.skils_label,
              isEditMode: true,
              callback: () {
                navigator.push(AppRouteInfo.editSkills(profile.skillls));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required String label,
    required String hint,
    required TextInputType keyboardType,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimens.d8.responsive()),
      child: MyTextFormField(
        hintText: hint,
        lable: label,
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
}
