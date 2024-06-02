import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app.dart';
import '../../../common_view/text_input.dart';
import 'upload_image_view.dart';

class CreateOrEditCommunityForm extends StatelessWidget {
  final GlobalKey<FormState> globalKey = GlobalKey();

  CreateOrEditCommunityForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Form(
        key: globalKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                BlocBuilder<CreateCommunityBloc, CreateCommunityState>(
                  builder: (context, state) {
                    if (state.logoImage?.path != null) {
                      return CustomNetworkImage(
                        shape: ImageShape.Circle,
                        filePath: state.logoImage!.path,
                        source: Source.Local,
                        width: 100,
                        height: 100,
                      );
                    } else {
                      return const CustomNetworkImage(
                        shape: ImageShape.Circle,
                        filePath: '',
                        source: Source.Local,
                        width: 100,
                        height: 100,
                      );
                    }
                  },
                ),
                InkWell(
                  onTap: () async {
                    final imagePicker = ImagePicker();
                    final pickedImage = await imagePicker.pickImage(
                        source: ImageSource.gallery);

                    if (pickedImage != null) {
                      context.read<CreateCommunityBloc>().add(
                          LogoImageFileChangedCreateCommunity(
                              imageFile: pickedImage));
                    }
                  },
                  child: Container(
                    width: 32.0,
                    height: 32.0,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.orangeLite,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.edit,
                        color: AppColors.white,
                        size: 16.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: MyTextFormField(
                  hintText: S.current.name_community_hint,
                  lable: S.current.name_label,
                  keyboardType: TextInputType.name,
                  onChanged: (value) {
                    context
                        .read<CreateCommunityBloc>()
                        .add(TitleTextFieldChanged(title: value));
                    return null;
                  },
                )),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: MyTextFormField(
                hintText: S.current.about_community_hint,
                lable: S.current.about_community_label,
                keyboardType: TextInputType.name,
                onChanged: (value) {
                  context
                      .read<CreateCommunityBloc>()
                      .add(AboutTextFieldChanged(about: value));

                  return null;
                },
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            BlocBuilder<CreateCommunityBloc, CreateCommunityState>(
              builder: (context, state) {
                if (state.coverImage?.path != null) {
                  return InkWell(
                    onTap: () async {
                      final imagePicker = ImagePicker();
                      final pickedImage = await imagePicker.pickImage(
                          source: ImageSource.gallery);

                      if (pickedImage != null) {
                        context.read<CreateCommunityBloc>().add(
                            CoverImageFileChangedCreateCommunity(
                                imageFile: pickedImage));
                      }
                    },
                    child: UploadImageView(
                      imageUrl: state.coverImage!.path,
                      imageSourceType: ImageSourceType.file,
                    ),
                  );
                } else {
                  return InkWell(
                    onTap: () async {
                      final imagePicker = ImagePicker();
                      final pickedImage = await imagePicker.pickImage(
                          source: ImageSource.gallery);

                      if (pickedImage != null) {
                        context.read<CreateCommunityBloc>().add(
                            CoverImageFileChangedCreateCommunity(
                                imageFile: pickedImage));
                      }
                    },
                    child: const UploadImageView(
                      imageUrl: null,
                    ),
                  ); // Or any other widget you prefer
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
