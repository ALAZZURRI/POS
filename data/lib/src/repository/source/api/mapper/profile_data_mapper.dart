import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../profile/models/remote_profile_model.dart';
import 'interest_data_mapper.dart';
import 'skill_data_mapper.dart';

@Injectable()
class ProfileDataMapper
    extends BaseDataMapper<RemoteProfileModel, ProfileEntity> {
  ProfileDataMapper(this._skillDataMapper, this._interestDataMapper);

  final SkillDataMapper _skillDataMapper;
  final InterestDataMapper _interestDataMapper;

  @override
  ProfileEntity mapToEntity(RemoteProfileModel? data) {
    return ProfileEntity(
      id: data?.id ?? ProfileEntity.defaultId,
      firstName: data?.firstName ?? ProfileEntity.defaultFirstName,
      lastName: data?.lastName ?? ProfileEntity.defaultLastName,
      bio: data?.bio ?? ProfileEntity.defaultBio,
      avatar: data?.avatar ?? ProfileEntity.defaultAvatar,
      phoneNumber: data?.phoneNumber ?? ProfileEntity.defaultPhoneNumber,
      emailNotificationPreference: data?.emailNotificationPreference ??
          ProfileEntity.defaultEmailNotificationPreference,
      smsNotificationPreference: data?.smsNotificationPreference ??
          ProfileEntity.defaultSmsNotificationPreference,
      numberOfPoints:
          data?.numberOfPoints ?? ProfileEntity.defaultNumberOfPoints,
      numberOfPosts: data?.numberOfPosts ?? ProfileEntity.defaultNumberOfPosts,
      numberOfRecognitions: data?.numberOfRecognitions ??
          ProfileEntity.defaultNumberOfRecognitions,
      positionTitle: data?.positionTitle ?? ProfileEntity.defaultPosition,
      depardmentTitle:
          data?.depardmentTitle ?? ProfileEntity.defaultDepardmentName,
      companyName: data?.companyName ?? ProfileEntity.defaultCompanyName,
      countryName: data?.countryName ?? ProfileEntity.defaultCountryName,
      cityName: data?.cityName ?? ProfileEntity.defaultCityName,
      address: data?.address ?? ProfileEntity.defaultAaddress,
      gender: data?.gender ?? ProfileEntity.defaultGender,
      skillls: _skillDataMapper.mapToListEntity(data?.skillls),
      interests: _interestDataMapper.mapToListEntity(data?.interests),
    );
  }
}
