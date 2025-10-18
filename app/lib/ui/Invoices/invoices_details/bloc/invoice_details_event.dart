import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'invoice_details_event.freezed.dart';

abstract class InvoiceDetailsEvent extends BaseBlocEvent {
  const InvoiceDetailsEvent();
}

@freezed
class InvoiceDetailsPageInitiated extends InvoiceDetailsEvent
    with _$InvoiceDetailsPageInitiated {
  const factory InvoiceDetailsPageInitiated({required String invoiceId}) =
      _InvoiceDetailsPageInitiated;
}

@freezed
class InvoiceDeleted extends InvoiceDetailsEvent with _$InvoiceDeleted {
  const factory InvoiceDeleted({
    required String invoiceId,
  }) = _InvoiceDeleted;
}

