import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_interest_model.freezed.dart';
part 'remote_interest_model.g.dart';

@freezed
class RemoteInterestModel with _$RemoteInterestModel {
  const RemoteInterestModel._();

  const factory RemoteInterestModel({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'interestID') String? interestId,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'name') String? interestName,
  }) = _RemoteInterestModel;

  factory RemoteInterestModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteInterestModelFromJson(json);
}
