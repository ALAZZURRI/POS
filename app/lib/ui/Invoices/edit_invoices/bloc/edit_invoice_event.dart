import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../base/bloc/base_bloc_event.dart';

part 'edit_invoice_event.freezed.dart';

abstract class EditInvoiceEvent extends BaseBlocEvent {
  const EditInvoiceEvent();
}

@freezed
class EditInvoicePageInitiated extends EditInvoiceEvent
    with _$EditInvoicePageInitiated {
  const factory EditInvoicePageInitiated({
    required String invoiceId,
  }) = _EditInvoicePageInitiated;
}

@freezed
class EditCustomerNameChanged extends EditInvoiceEvent
    with _$EditCustomerNameChanged {
  const factory EditCustomerNameChanged({
    required String customerName,
  }) = _EditCustomerNameChanged;
}

@freezed
class EditCustomerPhoneChanged extends EditInvoiceEvent
    with _$EditCustomerPhoneChanged {
  const factory EditCustomerPhoneChanged({
    required String customerPhone,
  }) = _EditCustomerPhoneChanged;
}

@freezed
class EditCustomerEmailChanged extends EditInvoiceEvent
    with _$EditCustomerEmailChanged {
  const factory EditCustomerEmailChanged({
    required String customerEmail,
  }) = _EditCustomerEmailChanged;
}

@freezed
class EditInvoiceNumberChanged extends EditInvoiceEvent
    with _$EditInvoiceNumberChanged {
  const factory EditInvoiceNumberChanged({
    required String invoiceNumber,
  }) = _EditInvoiceNumberChanged;
}

@freezed
class EditAmountChanged extends EditInvoiceEvent
    with _$EditAmountChanged {
  const factory EditAmountChanged({
    required String amount,
  }) = _EditAmountChanged;
}

@freezed
class InvoiceItemAdded extends EditInvoiceEvent with _$InvoiceItemAdded {
  const factory InvoiceItemAdded({
    required InvoiceItemEntity invoiceItem,
  }) = _InvoiceItemAdded;
}

@freezed
class InvoiceItemUpdated extends EditInvoiceEvent with _$InvoiceItemUpdated {
  const factory InvoiceItemUpdated({
    required int index,
    required InvoiceItemEntity invoiceItem,
  }) = _InvoiceItemUpdated;
}

@freezed
class InvoiceItemRemoved extends EditInvoiceEvent with _$InvoiceItemRemoved {
  const factory InvoiceItemRemoved({
    required int index,
  }) = _InvoiceItemRemoved;
}

@freezed
class EditInvoiceButtonPressed extends EditInvoiceEvent
    with _$EditInvoiceButtonPressed {
  const factory EditInvoiceButtonPressed({
    required String invoiceId,
  }) = _EditInvoiceButtonPressed;
}
