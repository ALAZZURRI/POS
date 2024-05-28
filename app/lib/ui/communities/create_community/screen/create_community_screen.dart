import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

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
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text(
              S.current.create_community_label,
            ),
          ),
          body: const CreateCommunityBodyView()),
    );
  }
}
