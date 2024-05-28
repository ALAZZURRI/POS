import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_recognitions_model.freezed.dart';
part 'remote_recognitions_model.g.dart';

@freezed
class RemoteRecognitionModel with _$RemoteRecognitionModel {
  const RemoteRecognitionModel._();

  const factory RemoteRecognitionModel({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'recognitionTypeName') String? recognitionTypeName,
    @JsonKey(name: 'recognitionTypeIcon') String? recognitionTypeIcon,
    @JsonKey(name: 'byIdName') String? byIdName,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'recognitiondDate') String? recognitiondDate,
    @JsonKey(name: 'amount') int? amount,
  }) = _RemoteRecognitionModel;

  factory RemoteRecognitionModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteRecognitionModelFromJson(json);
}
