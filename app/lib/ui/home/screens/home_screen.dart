import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../common_view/common_scaffold.dart';
import '../../../app.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState
    extends BasePageState<HomeScreen, HomeBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          navigator.push(const AppRouteInfo.createPost());
        },
        backgroundColor: AppColors.defaultAppColor.primaryColor,
        foregroundColor: AppColors.white,
        child: const Icon(Icons.add),
      ),
      backgroundColor: AppColors.white,
      body: const HomeBodyView(),
    );
  }
}
