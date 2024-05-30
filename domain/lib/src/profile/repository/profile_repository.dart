import 'dart:async';

import '../../../domain.dart';

abstract class ProfileRepository {
  FutureOr<ProfileEntity?> getProfileById(
      {required bool isMyProfile, required String id});

  FutureOr<Object?> editProfile(
      {required String id, required Object profileData});

  FutureOr<Object?> manageUserSkills({required List<String> skillsIds});

  FutureOr<Object?> manageUserInterest({required List<String> interestsIds});

  FutureOr<Object?> updateAppNotificationPreference(
      {required bool isEnabled});

  FutureOr<NotificationPreferenceEntity?> getNotificationPreference();
}
