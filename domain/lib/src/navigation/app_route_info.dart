import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_route_info.freezed.dart';

/// page
@freezed
class AppRouteInfo with _$AppRouteInfo {
  const factory AppRouteInfo.login() = _Login;
  const factory AppRouteInfo.onboard() = _Onboard;
  const factory AppRouteInfo.invoices() = _Invoices;
  const factory AppRouteInfo.invoiceDetails(String invoiceId) =
      _InvoiceDetails;
  const factory AppRouteInfo.createInvoice() = _CreateInvoice;
  const factory AppRouteInfo.editInvoice(String invoiceId) = _EditInvoice;
}
