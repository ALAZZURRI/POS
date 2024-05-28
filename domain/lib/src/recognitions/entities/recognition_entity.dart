import 'package:freezed_annotation/freezed_annotation.dart';

part 'recognition_entity.freezed.dart';

@freezed
class RecognitionEntity with _$RecognitionEntity {
  const factory RecognitionEntity({
    @Default(RecognitionEntity.defaultId) String? id,
    @Default(RecognitionEntity.defaultMessage) String? message,
    @Default(RecognitionEntity.defaultRecognitionTypeName)
    String? recognitionTypeName,
    @Default(RecognitionEntity.defaultRecognitionTypeIcon)
    String? recognitionTypeIcon,
    @Default(RecognitionEntity.defaultByIdName) String? byIdName,
    @Default(RecognitionEntity.defaultRecognitiondDate)
    String? recognitiondDate,
    @Default(RecognitionEntity.defaultAmount) int? amount,
  }) = _RecognitionEntity;

  static const defaultId = '';
  static const defaultMessage = '';
  static const defaultRecognitionTypeName = '';
  static const defaultRecognitionTypeIcon = '';
  static const defaultByIdName = '';
  static const defaultRecognitiondDate = '';
  static const defaultAmount = 0;
}
