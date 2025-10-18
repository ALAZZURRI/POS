import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'invoices_list_state.freezed.dart';

@freezed
class InvoicesListState extends BaseBlocState with _$InvoicesListState {
  factory InvoicesListState({
    @Default([]) List<InvoiceEntity> invoices,
    @Default(false) bool isShimmerLoading,
    AppException? loadInvoicessException,
  }) = _InvoicesListState;
}
