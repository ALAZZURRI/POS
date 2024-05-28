import 'package:freezed_annotation/freezed_annotation.dart';

part 'recognition_type_entity.freezed.dart';

@freezed
class RecognitionTypeEntity with _$RecognitionTypeEntity {
  const factory RecognitionTypeEntity({
    @Default(RecognitionTypeEntity.defaultId) String? recognitionTypeId,
    @Default(RecognitionTypeEntity.defaulTtitle) String? title,
    @Default(RecognitionTypeEntity.defaultIcon) String? icon,
  }) = _RecognitionTypeEntity;

  static const defaultId = '';
  static const defaulTtitle = '';
  static const defaultIcon = '';
}
