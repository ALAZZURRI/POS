import 'dart:async';

import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'edit_interrests_event.freezed.dart';

abstract class EditInterrestsListEvent extends BaseBlocEvent {
  const EditInterrestsListEvent();
}

@freezed
class EditInterrestsListPageInitiated extends EditInterrestsListEvent
    with _$EditInterrestsListPageInitiated {
  const factory EditInterrestsListPageInitiated() =
      _EditInterrestsListPageInitiated;
}

@freezed
class EditInterrestsListPageRefreshed extends EditInterrestsListEvent
    with _$EditInterrestsListPageRefreshed {
  const factory EditInterrestsListPageRefreshed({
    required Completer<void> completer,
  }) = _EditInterrestsListPageRefreshed;
}

@freezed
class ManageUserInterrestsButtonPressed extends EditInterrestsListEvent
    with _$ManageUserInterrestsButtonPressed {
  const factory ManageUserInterrestsButtonPressed({
    @Default('') String userId,
  }) = _ManageUserInterrestsButtonPressed;
}

@freezed
class InterrestsChanged extends EditInterrestsListEvent with _$InterrestsChanged {
  const factory InterrestsChanged({
    required List<InterestEntity> selectInterrests,
  }) = _InterrestsChanged;
}

