import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'my_career_event.freezed.dart';


abstract class MyCareerEvent extends BaseBlocEvent {
  const MyCareerEvent();
}

@freezed
class MyCareerScreenInitiated extends MyCareerEvent with _$MyCareerScreenInitiated {
  const factory MyCareerScreenInitiated() = _MyCareerScreenInitiated;
}
