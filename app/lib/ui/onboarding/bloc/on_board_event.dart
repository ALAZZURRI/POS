import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'on_board_event.freezed.dart';

abstract class OnboardEvent extends BaseBlocEvent {
  const OnboardEvent();
}

@freezed
class OnboardingCompletedEvent extends OnboardEvent
    with _$OnboardingCompletedEvent {
  const factory OnboardingCompletedEvent() = _OnboardingCompletedEvent;
}
