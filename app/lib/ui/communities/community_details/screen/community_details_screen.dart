import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class CommunityDetailsScreen extends StatefulWidget {
  const CommunityDetailsScreen({required this.communityEntity, super.key});

  final CommunityEntity communityEntity;

  @override
  State<StatefulWidget> createState() {
    return _CommunityDetailsScreenState();
  }
}

class _CommunityDetailsScreenState
    extends BasePageState<CommunityDetailsScreen, CommunityDetailsBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      body: CommunityDetailsBodyView(
        communityEntity: widget.communityEntity,
      ),
    );
  }
}
