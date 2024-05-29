import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        appBar: CommonAppBar(
            leadingIcon: LeadingIcon.none,
            text: S.current.events_label,
            titleType: AppBarTitle.text,
            actions: [
              IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    Share.share('check out my website https://example.com');
                  })
            ]),
        body: const SafeArea(
          child: EventsBodyView(),
        ));
  }
}
