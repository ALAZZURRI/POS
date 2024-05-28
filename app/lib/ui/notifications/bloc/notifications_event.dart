import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'notifications_event.freezed.dart';


abstract class NotificationsEvent extends BaseBlocEvent {
  const NotificationsEvent();
}

@freezed
class NotificationsScreenInitiated extends NotificationsEvent with _$NotificationsScreenInitiated {
  const factory NotificationsScreenInitiated() = _NotificationsScreenInitiated;
}
