import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreatePostScreenState();
  }
}

class _CreatePostScreenState
    extends BasePageState<CreatePostScreen, CreatePostBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {},
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.public),
              onPressed: () {
                bloc.add(const PrivacySettingChanged(privacySetting: 0));
              },
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: FilledButton(
                onPressed: () {
                  bloc.add(const CreatePostButtonPressed());
                },
                child: Text(S.current.add_post_label),
              ),
            ),
          ],
        ),
        body: const CreateOrEditPostBodyView(),
      ),
    );
  }
}
