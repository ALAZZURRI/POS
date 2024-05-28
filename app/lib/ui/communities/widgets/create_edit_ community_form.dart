import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/text_input.dart';
import 'upload_image_view.dart';

class CreateOrEditCommunityForm extends BaseWidget {
  CreateOrEditCommunityForm({required this.isEditMode, super.key});

  final bool isEditMode;

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> globalKey = GlobalKey();

    return SafeArea(
      child: Padding(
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
                      hintText: S.current.name_community_hint,
                      lable: S.current.name_label,
                      keyboardType: TextInputType.emailAddress,
                      controller: emailController,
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
                    hintText: S.current.about_community_hint,
                    lable: S.current.about_community_label,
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
              const SizedBox(
                height: 16,
              ),
              UploadImageView(
                imageUrl:
                    isEditMode ? 'https://i.pravatar.cc/150?img=60' : null,
              ),
              const Expanded(
                child: SizedBox(
                  height: 16,
                ),
              ),
              FilledButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(40),
                ),
                onPressed: () {
                  navigator.showDialog(
                    AppPopupInfo.successDialog(
                      title: S.current.create_community_title,
                      message: S.current.create_community_title,
                      onPositiveButtonPressed: Func0(() async {}),
                      onNeutralButtonPressed: Func0(() async {}),
                    ),
                    useRootNavigator: true,
                  );
                },
                child:
                    Text(isEditMode ? S.current.edit : S.current.create_label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
