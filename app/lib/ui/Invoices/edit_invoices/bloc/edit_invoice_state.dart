import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';
import '../../../../base/bloc/base_bloc_state.dart';

part 'edit_invoice_state.freezed.dart';

@freezed
class EditInvoiceState extends BaseBlocState with _$EditInvoiceState {
  const factory EditInvoiceState({
    @Default('') String customerName,
    @Default('') String customerPhone,
    @Default('') String customerEmail,
    @Default('') String invoiceNumber,
    @Default('') String amount,
    @Default(false) bool showEditButtonLoading,
    @Default(<InvoiceItemEntity>[]) List<InvoiceItemEntity> invoiceItems,
    @Default(InvoiceEntity()) InvoiceEntity invoiceEntity,
    @Default(false) bool isShimmerLoading,
    AppException? exception,
  }) = _EditInvoiceState;
}
