import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class EditPostScreen extends StatefulWidget {
  const EditPostScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _EditPostScreenState();
  }
}

class _EditPostScreenState extends BasePageState<EditPostScreen, EditPostBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            // Add your close button functionality here
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.public),
            onPressed: () {
              // Add your public button functionality here
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FilledButton(
              onPressed: () {},
              child: Text(S.current.add_post_label),
            ),
          ),
        ],
      ),
      body: const CreateOrEditPostBodyView(),
    );
  }
}
