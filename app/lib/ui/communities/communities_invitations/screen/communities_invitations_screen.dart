import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../widgets/communities_invitations_body_view.dart';

@RoutePage()
class CommunitiesInvitationsScreen extends StatelessWidget {
  const CommunitiesInvitationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CommunitiesInvitationsBodyView();
  }
}
