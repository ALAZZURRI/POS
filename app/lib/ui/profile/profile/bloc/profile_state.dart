import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState extends BaseBlocState with _$ProfileState {
  factory ProfileState({
    @Default(ProfileEntity()) ProfileEntity profile,
    @Default(false) bool isShimmerLoading,
    AppException? loadProfileException,
  }) = _ProfileState;
}
