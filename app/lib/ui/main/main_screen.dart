import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../navigation/app_navigator_impl.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _bottomBarKey = GlobalKey();
    final AppNavigator navigator = GetIt.instance.get<AppNavigator>();

    return Scaffold(
      body: AutoTabsScaffold(
        routes: (navigator as AppNavigatorImpl).tabRoutes,
        bottomNavigationBuilder: (_, tabsRouter) {
          navigator.tabsRouter = tabsRouter;

          return BottomNavigationBar(
              key: _bottomBarKey,
              currentIndex: tabsRouter.activeIndex,
              onTap: (index) {
                if (index == tabsRouter.activeIndex) {
                  navigator.popUntilRootOfCurrentBottomTab();
                }
                tabsRouter.setActiveIndex(index);
              },
              showSelectedLabels: true,
              showUnselectedLabels: true,
              type: BottomNavigationBarType.fixed,
              items: BottomTab.values
                  .map(
                    (tab) => BottomNavigationBarItem(
                      label: tab.title,
                      icon: tab.icon,
                      activeIcon: tab.activeIcon,
                    ),
                  )
                  .toList());
        },
      ),
    );
  }
}
