import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'edit_interrests_state.freezed.dart';

@freezed
class EditInterrestsListState extends BaseBlocState
    with _$EditInterrestsListState {
  factory EditInterrestsListState({
    @Default([]) List<InterestEntity> interests,
    @Default([]) List<InterestEntity> selectdInterests,
    @Default(false) bool showEdiltInterestsButtonLoading,
    @Default(false) bool isShimmerLoading,
    AppException? loadInterestsException,
  }) = _EditInterrestsListState;
}
