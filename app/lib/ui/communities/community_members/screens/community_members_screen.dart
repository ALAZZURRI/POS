import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../widgets/community_members_body_view.dart';

@RoutePage()
class CommunityMembersScreen extends StatefulWidget {
  const CommunityMembersScreen({required this.communityEntity, super.key});

  final CommunityEntity communityEntity;

  @override
  State<StatefulWidget> createState() {
    return _CommunityMembersScreenState();
  }
}

class _CommunityMembersScreenState
    extends BasePageState<CommunityMembersScreen, CommunityMembersBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
        appBar: CommonAppBar(
          leadingIcon: LeadingIcon.none,
          text: S.current.members_label,
          titleType: AppBarTitle.text,
        ),
        body: SafeArea(
          child: CommunityMembersBodyView(
            communityEntity: widget.communityEntity,
          ),
        ));
  }
}
