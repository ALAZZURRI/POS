import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'polls_state.freezed.dart';

@freezed
class PollsState extends BaseBlocState with _$PollsState {
  const factory PollsState() = _PollsState;
}
