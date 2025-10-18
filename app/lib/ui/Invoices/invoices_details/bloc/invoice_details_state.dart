import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'invoice_details_state.freezed.dart';

@freezed
class InvoiceDetailsState extends BaseBlocState with _$InvoiceDetailsState {
  factory InvoiceDetailsState({
    @Default(InvoiceEntity()) InvoiceEntity invoiceEntity,
    @Default(false) bool isShimmerLoading,
    AppException? exception,
  }) = _InvoiceDetailsState;
}
