import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../../../common_view/paged_view/controller/common_paging_controller.dart';

@RoutePage<bool>()
class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CommunitiesScreenState();
  }
}

class _CommunitiesScreenState
    extends BasePageState<CommunitiesScreen, CommunitiesListBloc> {
  late final _pagingController = CommonPagingController<CommunityEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const CommunitiesListPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const CommunitiesLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CommunitiesListBloc, CommunitiesListState>(
          listenWhen: (previous, current) =>
              previous.communities != current.communities,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.communities);
          },
        ),
        BlocListener<CommunitiesListBloc, CommunitiesListState>(
          listenWhen: (previous, current) =>
              previous.loadCommunitiessException !=
              current.loadCommunitiessException,
          listener: (context, state) {
            _pagingController.error = state.loadCommunitiessException;
          },
        ),
      ],
      child: child,
    );
  }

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
                  onPressed: () async {
                    final res =
                        navigator.push(const AppRouteInfo.createCommunity());

                    final bool neeRefresh = await res as bool;
                    if (neeRefresh) {
                      bloc.add(const CommunitiesListPageInitiated());
                    }
                  }),
              IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    navigator.push(const AppRouteInfo.search());
                  })
            ]),
        body: SafeArea(
          child: BlocBuilder<CommunitiesListBloc, CommunitiesListState>(
            buildWhen: (previous, current) =>
                previous.communities != current.communities ||
                previous.isShimmerLoading != current.isShimmerLoading,
            builder: (context, state) {
              return CommunitiesBodyView(
                state: state,
                pagingController: _pagingController,
                bloc: bloc,
              );
            },
          ),
        ));
  }
}
