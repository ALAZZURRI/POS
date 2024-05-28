import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'profile_event.freezed.dart';

abstract class ProfileEvent extends BaseBlocEvent {
  const ProfileEvent();
}

@freezed
class ProfilePageInitiated extends ProfileEvent
    with _$ProfilePageInitiated {
  const factory ProfilePageInitiated({required String id}) =
      _ProfilePageInitiated;
}
