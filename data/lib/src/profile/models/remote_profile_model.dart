import 'package:freezed_annotation/freezed_annotation.dart';

import '../../lookups/models/remote_interest_model.dart';
import '../../lookups/models/remote_skill_model.dart';

part 'remote_profile_model.freezed.dart';
part 'remote_profile_model.g.dart';

@freezed
class RemoteProfileModel with _$RemoteProfileModel {
  const RemoteProfileModel._();

  const factory RemoteProfileModel({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'firstName') String? firstName,
    @JsonKey(name: 'lastName') String? lastName,
    @JsonKey(name: 'bio') String? bio,
    @JsonKey(name: 'avatar') String? avatar,
    @JsonKey(name: 'phoneNumber') String? phoneNumber,
    @JsonKey(name: 'emailNotificationPreference')
    bool? emailNotificationPreference,
    @JsonKey(name: 'smsNotificationPreference') bool? smsNotificationPreference,
    @JsonKey(name: 'numberOfPoints') int? numberOfPoints,
    @JsonKey(name: 'numberOfPosts') int? numberOfPosts,
    @JsonKey(name: 'numberOfRecognitions') int? numberOfRecognitions,
    @JsonKey(name: 'positionTitle') String? positionTitle,
    @JsonKey(name: 'depardmentTitle') String? depardmentTitle,
    @JsonKey(name: 'companyName') String? companyName,
    @JsonKey(name: 'countryName') String? countryName,
    @JsonKey(name: 'cityName') String? cityName,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'gender') String? gender,
    @JsonKey(name: 'skillls') List<RemoteSkillModel>? skillls,
    @JsonKey(name: 'interests') List<RemoteInterestModel>? interests,
  }) = _RemoteProfileModel;

  factory RemoteProfileModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteProfileModelFromJson(json);
}
