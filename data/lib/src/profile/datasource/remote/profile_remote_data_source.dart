import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../repository/source/api/mapper/profile_data_mapper.dart';

@LazySingleton(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl(this._appApiService, this._profileDataMapper);

  final AppApiService _appApiService;

  final ProfileDataMapper _profileDataMapper;

  @override
  FutureOr<ProfileEntity?> getProfileById(
      {required bool isMyProfile, required String id}) async {
    final result = await _appApiService.getUserProfile(id: id);
    return _profileDataMapper.mapToEntity(result?.data);
  }

  @override
  FutureOr<Object?> editProfile(
      {required String id, required Object profileData}) async {
    final result =
        await _appApiService.editProfile(id: id, profileData: profileData);
    return result;
  }

  @override
  FutureOr<Object?> manageUserInterest(
      {required List<String> interestsIds}) async {
    final result =
        await _appApiService.manageUserInterest(interestsIds: interestsIds);
    return result;
  }

  @override
  FutureOr<Object?> manageUserSkills({required List<String> skillsIds}) async {
    final result = await _appApiService.manageUserSkills(skillsIds: skillsIds);
    return result;
  }

  @override
  FutureOr<bool> getAppNotificationPreferenceAsync() async {
    final result = await _appApiService.getAppNotificationPreferenceAsync();
    return result!.data!;
  }

  @override
  FutureOr<Object?> updateAppNotificationPreferenceAsync(
      {required bool isEnabled}) async {
      final result = await _appApiService.updateAppNotificationPreference(isEnabled:isEnabled);
    return result;
  }
}

abstract class ProfileRemoteDataSource {
  FutureOr<ProfileEntity?> getProfileById({
    required bool isMyProfile,
    required String id,
  });

  FutureOr<Object?> editProfile({
    required String id,
    required Object profileData,
  });

  FutureOr<Object?> manageUserSkills({required List<String> skillsIds});

  FutureOr<Object?> manageUserInterest({required List<String> interestsIds});

  FutureOr<Object?> updateAppNotificationPreferenceAsync(
      {required bool isEnabled});

  FutureOr<bool> getAppNotificationPreferenceAsync();
}
