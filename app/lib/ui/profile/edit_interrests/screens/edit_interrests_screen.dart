import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../../../common_view/list_view_loader.dart';

@RoutePage<bool>()
class EditInterrestsScreen extends StatefulWidget {
  const EditInterrestsScreen({required this.interrests, super.key});

  final List<InterestEntity> interrests;

  @override
  State<StatefulWidget> createState() {
    return _EditInterrestsScreenState();
  }
}

class _EditInterrestsScreenState
    extends BasePageState<EditInterrestsScreen, EditInterrestsListBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(const EditInterrestsListPageInitiated());
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<EditInterrestsListBloc, EditInterrestsListState>(
          listenWhen: (previous, current) {
            return previous.interests != current.interests;
          },
          listener: (context, state) {},
        ),
        BlocListener<EditInterrestsListBloc, EditInterrestsListState>(
          listenWhen: (previous, current) =>
              previous.loadInterestsException != current.loadInterestsException,
          listener: (context, state) {},
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<EditInterrestsListBloc, EditInterrestsListState>(
      buildWhen: (previous, current) =>
          previous.interests != current.interests ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return CommonScaffold(
          appBar: CommonAppBar(
            leadingIcon: LeadingIcon.none,
            text: S.current.skils_label,
            titleType: AppBarTitle.text,
            actions: state.interests.isNotEmpty
                ? [
                    IconButton(
                      icon: const Icon(Icons.done),
                      onPressed: () {
                        navigator.pop<bool>(result: true);

                        // bloc.add(const ManageUserInterrestsButtonPressed());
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

  Widget _buildRefreshIndicator(EditInterrestsListState state) =>
      RefreshIndicator(
        onRefresh: () {
          final completer = Completer<void>();
          bloc.add(EditInterrestsListPageRefreshed(completer: completer));
          return completer.future;
        },
        child: state.isShimmerLoading
            ? const ListViewLoader()
            : _buildCommonPagedListView(state),
      );

  Widget _buildCommonPagedListView(EditInterrestsListState state) {
    return SafeArea(
      child: state.interests.isEmpty
          ? Center(
              child: Text(S.current.no_interests_available_label),
            )
          : EditInterrestsBodyView(
              userInterrests: widget.interrests,
              interrests: state.interests,
            ),
    );
  }
}
