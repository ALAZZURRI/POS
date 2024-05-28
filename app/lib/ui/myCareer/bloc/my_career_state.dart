import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'my_career_state.freezed.dart';

@freezed
class MyCareerState extends BaseBlocState with _$MyCareerState {
  const factory MyCareerState() = _MyCareerState;
}
