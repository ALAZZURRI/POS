import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain.dart';

part 'profile_entity.freezed.dart';

@freezed
class ProfileEntity with _$ProfileEntity {
  const factory ProfileEntity({
    @Default(ProfileEntity.defaultId) String id,
    @Default(ProfileEntity.defaultFirstName) String firstName,
    @Default(ProfileEntity.defaultLastName) String lastName,
    @Default(ProfileEntity.defaultBio) String bio,
    @Default(ProfileEntity.defaultAvatar) String avatar,
        @Default(ProfileEntity.defaultPhoneNumber) String phoneNumber,
    @Default(ProfileEntity.defaultEmailNotificationPreference)
    bool emailNotificationPreference,
    @Default(ProfileEntity.defaultSmsNotificationPreference)
    bool smsNotificationPreference,
    @Default(ProfileEntity.defaultNumberOfPoints) int numberOfPoints,
    @Default(ProfileEntity.defaultNumberOfPosts) int numberOfPosts,
    @Default(ProfileEntity.defaultNumberOfRecognitions)
    int numberOfRecognitions,
    @Default(ProfileEntity.defaultPosition) String positionTitle,
    @Default(ProfileEntity.defaultDepardmentName) String depardmentTitle,
    @Default(ProfileEntity.defaultCompanyName) String companyName,
    @Default(ProfileEntity.defaultCountryName) String countryName,
    @Default(ProfileEntity.defaultCityName) String cityName,
    @Default(ProfileEntity.defaultAaddress) String address,
    @Default(ProfileEntity.defaultGender) String gender,
    @Default(ProfileEntity.defaultSkillls) List<SkillEntity> skillls,
    @Default(ProfileEntity.defaultInterests) List<InterestEntity> interests,
  }) = _ProfileEntity;

  static const defaultId = '';
  static const defaultFirstName = '';
  static const defaultLastName = '';
  static const defaultBio = '';
  static const defaultAvatar = '';
  static const defaultPhoneNumber = '';
  static const defaultPosition = '';
  static const defaultDepardmentName = '';
  static const defaultCompanyName = '';
  static const defaultCountryName = '';
  static const defaultCityName = '';
  static const defaultAaddress = '';
  static const defaultGender = '';
  static const defaultEmailNotificationPreference = false;
  static const defaultSmsNotificationPreference = false;
  static const defaultNumberOfPoints = 0;
  static const defaultNumberOfPosts = 0;
  static const defaultNumberOfRecognitions = 0;
  static const List<SkillEntity> defaultSkillls = [];
  static const List<InterestEntity> defaultInterests = [];
}
