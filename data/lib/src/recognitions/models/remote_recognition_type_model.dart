import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_recognition_type_model.freezed.dart';
part 'remote_recognition_type_model.g.dart';

@freezed
class RemoteRecognitionTypeModel with _$RemoteRecognitionTypeModel {
  const RemoteRecognitionTypeModel._();

  const factory RemoteRecognitionTypeModel({
    @JsonKey(name: 'recognitionTypeId') String? id,
    @JsonKey(name: 'title') String? Title,
    @JsonKey(name: 'icon') String? Icon,
  }) = _RemoteRecognitionTypeModel;

  factory RemoteRecognitionTypeModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteRecognitionTypeModelFromJson(json);
}
