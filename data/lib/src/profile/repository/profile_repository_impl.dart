import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../data.dart';
import '../datasource/remote/profile_remote_data_source.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._profileRemoteDataSource, this._appPreferences);

  final ProfileRemoteDataSource _profileRemoteDataSource;

  final AppPreferences _appPreferences;

  @override
  FutureOr<ProfileEntity?> getProfileById(
      {required bool isMyProfile, required String id}) async {
    final profileId = isMyProfile ? await _appPreferences.userId : id;
    return await _profileRemoteDataSource.getProfileById(
        id: profileId, isMyProfile: isMyProfile);
  }

  @override
  FutureOr<Object?> editProfile(
      {required String id, required Object profileData}) async {
    final userId = await _appPreferences.userId;
    final response = await _profileRemoteDataSource.editProfile(
        id: userId, profileData: profileData);
    return response;
  }

  @override
  FutureOr<Object?> manageUserInterest(
      {required List<String> interestsIds}) async {
    final response = await _profileRemoteDataSource.manageUserInterest(
        interestsIds: interestsIds);
    return response;
  }

  @override
  FutureOr<Object?> manageUserSkills({required List<String> skillsIds}) async {
    final response =
        await _profileRemoteDataSource.manageUserSkills(skillsIds: skillsIds);
    return response;
  }

  @override
  FutureOr<bool?> getAppNotificationPreferenceAsync() async {
    final response =
        await _profileRemoteDataSource.getAppNotificationPreferenceAsync();
    return response;
  }

  @override
  FutureOr<Object?> updateAppNotificationPreferenceAsync(
      {required bool isEnabled}) async {
    final response = await _profileRemoteDataSource
        .updateAppNotificationPreferenceAsync(isEnabled: isEnabled);
    return response;
  }
}
