import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'edit_community_state.freezed.dart';


@freezed
class EditCommunityState extends BaseBlocState with _$EditCommunityState {
  const factory EditCommunityState({
    @Default('') String title,
    @Default('') String about,
    @Default('') Object image,
    @Default('') String onPageError,
    @Default(false) bool showLoginButtonLoading,
  }) = _EditCommunityState;
}
