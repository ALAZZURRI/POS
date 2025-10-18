import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../base/bloc/base_bloc_event.dart';
import 'create_invoice_state.dart';

part 'create_invoice_event.freezed.dart';

abstract class CreateInvoiceEvent extends BaseBlocEvent {
  const CreateInvoiceEvent();
}

@freezed
class CustomerNameChanged extends CreateInvoiceEvent with _$CustomerNameChanged {
  const factory CustomerNameChanged({
    required String customerName,
  }) = _CustomerNameChanged;
}

@freezed
class CustomerPhoneChanged extends CreateInvoiceEvent with _$CustomerPhoneChanged {
  const factory CustomerPhoneChanged({
    required String customerPhone,
  }) = _CustomerPhoneChanged;
}

@freezed
class CustomerEmailChanged extends CreateInvoiceEvent with _$CustomerEmailChanged {
  const factory CustomerEmailChanged({
    required String customerEmail,
  }) = _CustomerEmailChanged;
}

@freezed
class InvoiceNumberChanged extends CreateInvoiceEvent with _$InvoiceNumberChanged {
  const factory InvoiceNumberChanged({
    required String invoiceNumber,
  }) = _InvoiceNumberChanged;
}

@freezed
class AmountChanged extends CreateInvoiceEvent with _$AmountChanged {
  const factory AmountChanged({
    required String amount,
  }) = _AmountChanged;
}


@freezed
class CreateInvoiceButtonPressed extends CreateInvoiceEvent
    with _$CreateInvoiceButtonPressed {
  const factory CreateInvoiceButtonPressed() = _CreateInvoiceButtonPressed;
}

@freezed
class InvoiceItemAdded extends CreateInvoiceEvent with _$InvoiceItemAdded {
  const factory InvoiceItemAdded({
    required InvoiceItemEntity InvoiceItem,
  }) = _InvoiceItemAdded;
}

@freezed
class InvoiceItemUpdated extends CreateInvoiceEvent with _$InvoiceItemUpdated {
  const factory InvoiceItemUpdated({
    required int index,
    required InvoiceItemEntity InvoiceItem,
  }) = _InvoiceItemUpdated;
}

@freezed
class InvoiceItemRemoved extends CreateInvoiceEvent with _$InvoiceItemRemoved {
  const factory InvoiceItemRemoved({
    required int index,
  }) = _InvoiceItemRemoved;
}