import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class EditCommunityScreen extends StatefulWidget {
  const EditCommunityScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _EditCommunityScreenState();
  }
}

class _EditCommunityScreenState
    extends BasePageState<EditCommunityScreen, EditCommunityBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text(
              S.current.edit_community_label,
            ),
          ),
          body: const EditCommunityBodyView()),
    );
  }
}
