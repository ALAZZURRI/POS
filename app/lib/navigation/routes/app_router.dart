import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../app.dart';

// ignore_for_file:prefer-single-widget-per-file
@AutoRouterConfig(
  replaceInRouteName: 'Screen,Route',
)
@LazySingleton()
class AppRouter extends $AppRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: LoginRoute.page),
        AutoRoute(page: OnboardRoute.page),
        AutoRoute(
            page: InvoicesRoute.page,
            initial: true,
            guards: [
              RouteGuard(GetIt.instance.get<IsLoggedInUseCase>(),
                  GetIt.instance.get<IsFirstLaunchAppUseCase>())
            ],
            path: '/'),
        AutoRoute(page: InvoiceDetailsRoute.page),
        AutoRoute(page: CreateInvoiceRoute.page),
        AutoRoute(page: EditInvoiceRoute.page)
      ];
}

