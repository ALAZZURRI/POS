import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'my_activity_state.freezed.dart';

@freezed
class MyActivityState extends BaseBlocState with _$MyActivityState {
  const factory MyActivityState() = _MyActivityState;
}
