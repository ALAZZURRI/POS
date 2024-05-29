import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../widgets/my_requests_communities_body_view.dart';

@RoutePage()
class MyRequestsCommunitiesScreen extends StatelessWidget {
  const MyRequestsCommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyRequestsCommunitiesBodyView();
  }
}
