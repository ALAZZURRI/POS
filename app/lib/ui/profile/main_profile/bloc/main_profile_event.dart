import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'main_profile_event.freezed.dart';

abstract class MainProfileEvent extends BaseBlocEvent {
  const MainProfileEvent();
}

@freezed
class MainProfilePageInitiated extends MainProfileEvent
    with _$MainProfilePageInitiated {
  const factory MainProfilePageInitiated({required String id}) =
      _MainProfilePageInitiated;
}

// @freezed
// class EnrollEventButtonPressed extends MainProfileEvent
//     with _$EnrollEventButtonPressed {
//   const factory EnrollEventButtonPressed({
//     @Default('') String eventId,
//     @Default('') String userId,
//   }) = _EnrollEventButtonPressed;
// }

