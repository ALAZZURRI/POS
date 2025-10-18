import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../app.dart';

@LazySingleton(as: BaseRouteInfoMapper)
class AppRouteInfoMapper extends BaseRouteInfoMapper {
  @override
  PageRouteInfo map(AppRouteInfo appRouteInfo) {
    return appRouteInfo.when(
      login: () => const LoginRoute(),
      onboard: () => const OnboardRoute(),
      invoices: () => const InvoicesRoute(),
      invoiceDetails: (String invoiceId) => InvoiceDetailsRoute(invoiceId:invoiceId),
      createInvoice: () => const CreateInvoiceRoute(),
      editInvoice: (String invoiceId) => EditInvoiceRoute(invoiceId:invoiceId),
    );
  }
}
