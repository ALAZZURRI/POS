import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CommunitiesScreenState();
  }
}

class _CommunitiesScreenState
    extends BasePageState<CommunitiesScreen, CommunitiesListBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
        appBar: CommonAppBar(
            leadingIcon: LeadingIcon.none,
            text: S.current.communities_label,
            titleType: AppBarTitle.text,
            actions: [
              IconButton(
                  icon: const Icon(Icons.group_add),
                  onPressed: () {
                    final res =  navigator
                        .push<bool>(const AppRouteInfo.createCommunity());

                    print('================== ${res}');
                  }),
              IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    navigator.push(const AppRouteInfo.search());
                  })
            ]),
        body: const SafeArea(
          child: CommunitiesBodyView(),
        ));
  }
}
