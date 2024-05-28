import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'my_activity_event.freezed.dart';


abstract class MyActivityEvent extends BaseBlocEvent {
  const MyActivityEvent();
}

@freezed
class MyActivityScreenInitiated extends MyActivityEvent with _$MyActivityScreenInitiated {
  const factory MyActivityScreenInitiated() = _MyActivityScreenInitiated;
}
