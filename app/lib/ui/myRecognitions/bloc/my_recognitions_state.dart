import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'my_recognitions_state.freezed.dart';

@freezed
class MyRecognitionsState extends BaseBlocState with _$MyRecognitionsState {
  factory MyRecognitionsState({
    @Default(LoadMoreOutput<RecognitionEntity>(data: <RecognitionEntity>[]))
    LoadMoreOutput<RecognitionEntity> recognitionsList,
    @Default(false) bool isShimmerLoading,
    AppException? exception,
  }) = _MyRecognitionsState;
}
