import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'my_awards_state.freezed.dart';

@freezed
class MyAwardsState extends BaseBlocState with _$MyAwardsState {
  const factory MyAwardsState() = _MyAwardsState;
}
