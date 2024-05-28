import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/paged_view/controller/common_paging_controller.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends BasePageState<HomeScreen, HomeBloc> {
  late final _pagingController = CommonPagingController<PostEntity>()
    ..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const HomeContentPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const PostsLoadMore()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) => previous.posts != current.posts,
          listener: (context, state) {
            _pagingController.appendLoadMoreOutput(state.posts);
          },
        ),
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) =>
              previous.loadHomeException != current.loadHomeException,
          listener: (context, state) {
            _pagingController.error = state.loadHomeException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return HomeBodyView(bloc: bloc, pagingController: _pagingController);
  }
}
