import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({required this.profile, super.key});

  final ProfileEntity profile;

  @override
  State<StatefulWidget> createState() {
    return _EditProfileScreenState();
  }
}

class _EditProfileScreenState
    extends BasePageState<EditProfileScreen, EditProfileBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(EditProfilePageInitiated(profile: widget.profile));
  }

  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(icon: const Icon(Icons.star), onPressed: () {}),
          ],
          title: Text(
            S.current.edit_profile_label,
          ),
        ),
        body: const EditProfileBodyView());
  }
}
