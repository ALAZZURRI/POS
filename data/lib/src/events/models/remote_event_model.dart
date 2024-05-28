import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_event_model.freezed.dart';
part 'remote_event_model.g.dart';

@freezed
class RemoteEventModel with _$RemoteEventModel {
  const RemoteEventModel._();

  const factory RemoteEventModel({
    @JsonKey(name: 'eventId') String? eventId,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'about') String? about,
    @JsonKey(name: 'eventDateTime') DateTime? eventDateTime,
    @JsonKey(name: 'countryName') String? countryName,
    @JsonKey(name: 'cityName') String? cityName,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'coverImageName') String? coverImageName,
  }) = _RemoteEventModel;

  factory RemoteEventModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteEventModelFromJson(json);
}
