import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_recognition_type_model.freezed.dart';
part 'remote_recognition_type_model.g.dart';

@freezed
class RemoteRecognitionTypeModel with _$RemoteRecognitionTypeModel {
  const RemoteRecognitionTypeModel._();

  const factory RemoteRecognitionTypeModel({
    @JsonKey(name: 'recognitionTypeId') String? recognitionTypeId,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'icon') String? icon,
  }) = _RemoteRecognitionTypeModel;

  factory RemoteRecognitionTypeModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteRecognitionTypeModelFromJson(json);
}
