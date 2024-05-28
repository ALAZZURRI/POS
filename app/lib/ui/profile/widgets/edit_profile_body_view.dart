import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import 'profile_image.dart';

class EditProfileBodyView extends StatelessWidget {
  const EditProfileBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: BlocBuilder<EditProfileBloc, EditProfileState>(
            buildWhen: (previous, current) =>
                previous.profile != current.profile,
            builder: (context, state) {
              return Column(
                children: [
                  ProfileImage(
                      isMe: true,
                      imageUrl:
                          '${UrlConstants.imageBaseUrl}${state.profile.avatar}'),
                  EditProfileForm(
                    profile: state.profile,
                  ),
                ],
              );
            }));
  }
}
