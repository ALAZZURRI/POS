import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../../../common_view/list_view_loader.dart';

@RoutePage()
class EditSkillsScreen extends StatefulWidget {
  const EditSkillsScreen({required this.skills, super.key});

  final List<SkillEntity> skills;

  @override
  State<StatefulWidget> createState() {
    return _EditSkillsScreenState();
  }
}

class _EditSkillsScreenState
    extends BasePageState<EditSkillsScreen, EditSkillsListBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(const EditSkillsListPageInitiated());
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<EditSkillsListBloc, EditSkillsListState>(
          listenWhen: (previous, current) {
            return previous.skills != current.skills;
          },
          listener: (context, state) {},
        ),
        BlocListener<EditSkillsListBloc, EditSkillsListState>(
          listenWhen: (previous, current) =>
              previous.loadSkillsException != current.loadSkillsException,
          listener: (context, state) {},
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<EditSkillsListBloc, EditSkillsListState>(
      buildWhen: (previous, current) =>
          previous.skills != current.skills ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return CommonScaffold(
          appBar: CommonAppBar(
            leadingIcon: LeadingIcon.none,
            text: S.current.skils_label,
            titleType: AppBarTitle.text,
            actions: state.skills.isNotEmpty
                ? [
                    IconButton(
                      icon: const Icon(Icons.done),
                      onPressed: () {
                        bloc.add(const ManageUserSkillsButtonPressed());
                      },
                    )
                  ]
                : [],
          ),
          body: _buildRefreshIndicator(state),
        );
      },
    );
  }

  Widget _buildRefreshIndicator(EditSkillsListState state) => RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(EditSkillsListPageRefreshed(completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(EditSkillsListState state) {
    return SafeArea(
      child: state.skills.isEmpty
          ? Center(
              child: Text(S.current.no_skills_available_label),
            )
          : EditSkillsBodyView(
              userSkills: widget.skills,
              skills: state.skills,
            ),
    );
  }
}
