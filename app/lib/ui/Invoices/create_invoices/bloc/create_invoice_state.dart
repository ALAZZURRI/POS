import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'create_invoice_state.freezed.dart';

@freezed
class CreateInvoiceState extends BaseBlocState with _$CreateInvoiceState {
  const factory CreateInvoiceState({
    @Default('') String customerName,
    @Default('') String customerPhone,
    @Default('') String customerEmail,
    @Default('') String invoiceNumber,
    @Default('') String amount,
    @Default(false) bool showCreateButtonLoading,
    @Default(<InvoiceItemEntity>[]) List<InvoiceItemEntity> invoiceItems,
  }) = _CreateInvoiceState;
}
