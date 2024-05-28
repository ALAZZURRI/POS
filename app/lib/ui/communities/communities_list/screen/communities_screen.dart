import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.defaultAppColor.primaryColor,
          foregroundColor: AppColors.white,
          child: const Icon(Icons.add),
        ),
        appBar: CommonAppBar(
            leadingIcon: LeadingIcon.none,
            text: S.current.communities_label,
            titleType: AppBarTitle.text,
            actions: [
              IconButton(icon: const Icon(Icons.group_add), onPressed: () {}),
              IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    context
                        .read<CommunitiesListBloc>()
                        .add(const CommunitiesListPageInitiated());
                  })
            ]),
        body: const SafeArea(
          child: CommunitiesBodyView(),
        ));
  }
}
