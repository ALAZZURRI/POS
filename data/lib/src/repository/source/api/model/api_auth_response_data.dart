import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_auth_response_data.freezed.dart';
part 'api_auth_response_data.g.dart';

@freezed
class ApiAuthResponseData with _$ApiAuthResponseData {
  const factory ApiAuthResponseData(
      {@JsonKey(name: 'token') String? accessToken,
      @JsonKey(name: 'userId') String? id,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'username') String? username}) = _ApiAuthResponseData;

  factory ApiAuthResponseData.fromJson(Map<String, dynamic> json) =>
      _$ApiAuthResponseDataFromJson(json);
}

@freezed
class ApiAuthResponseData2 with _$ApiAuthResponseData2 {
  const factory ApiAuthResponseData2(
      {@JsonKey(name: 'message') String? message,
      @JsonKey(name: 'isSuccess') bool? isSuccess,
      @JsonKey(name: 'code') String? code}) = _ApiAuthResponseData2;

  factory ApiAuthResponseData2.fromJson(Map<String, dynamic> json) =>
      _$ApiAuthResponseData2FromJson(json);
}
