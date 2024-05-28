import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_recognitions_model.freezed.dart';
part 'remote_recognitions_model.g.dart';

@freezed
class RemoteRecognitionsModel with _$RemoteRecognitionsModel {
  const RemoteRecognitionsModel._();

  const factory RemoteRecognitionsModel({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'recognitionTypeName') String? recognitionTypeName,
    @JsonKey(name: 'recognitionTypeIcon') String? recognitionTypeIcon,
    @JsonKey(name: 'username') String? username,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'recognitiondDate') String? recognitiondDate,
    @JsonKey(name: 'amount') int? amount,
    @JsonKey(name: 'byIdName') int? byIdName,
  }) = _RemoteRecognitionsModel;

  factory RemoteRecognitionsModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteRecognitionsModelFromJson(json);
}
