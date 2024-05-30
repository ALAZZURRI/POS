import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class CreateCommunityScreen extends StatefulWidget {
  const CreateCommunityScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreateCommunityScreenState();
  }
}

class _CreateCommunityScreenState
    extends BasePageState<CreateCommunityScreen, CreateCommunityBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      appBar: CommonAppBar(
          text: S.current.create_community_title,
          titleType: AppBarTitle.text,
          actions: [
            IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  bloc.add(const CreateCommunityButtonPressed());
                }),
          ]),
      body: const CreateCommunityBodyView(),
    );
  }
}

