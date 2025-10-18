import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'invoices_list_event.freezed.dart';

abstract class InvoicesListEvent extends BaseBlocEvent {
  const InvoicesListEvent();
}

@freezed
class InvoicesListPageInitiated extends InvoicesListEvent
    with _$InvoicesListPageInitiated {
  const factory InvoicesListPageInitiated() = _InvoicesListPageInitiated;
}

@freezed
class InvoicesListPageRefreshed extends InvoicesListEvent
    with _$InvoicesListPageRefreshed {
  const factory InvoicesListPageRefreshed({
    required Completer<void> completer,
  }) = _InvoicesListPageRefreshed;
}
