import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'change_password_event.freezed.dart';

abstract class ChangePasswordEvent extends BaseBlocEvent {
  const ChangePasswordEvent();
}

@freezed
class ChangePasswordScreenInitiated extends ChangePasswordEvent
    with _$ChangePasswordScreenInitiated {
  const factory ChangePasswordScreenInitiated() = _ChangePasswordScreenInitiated;
}
