import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'main_profile_state.freezed.dart';

@freezed
class MainProfileState extends BaseBlocState with _$MainProfileState {
  factory MainProfileState({
    @Default(ProfileEntity()) ProfileEntity profile,
    @Default(false) bool isShimmerLoading,
    AppException? loadProfileException,
  }) = _MainProfileState;
}
