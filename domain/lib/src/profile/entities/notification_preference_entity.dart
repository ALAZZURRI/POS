import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_preference_entity.freezed.dart';

@freezed
class NotificationPreferenceEntity with _$NotificationPreferenceEntity {
  const factory NotificationPreferenceEntity({
    @Default(NotificationPreferenceEntity.defaultEmailNotificationPreference)
    bool emailNotificationPreference,
    @Default(NotificationPreferenceEntity.defaultSmsNotificationPreference)
    bool smsNotificationPreference,
    @Default(NotificationPreferenceEntity.defaultAppNotificationPreference)
    bool appNotificationPreference,
  }) = _NotificationPreferenceEntity;

  static const defaultEmailNotificationPreference = false;
  static const defaultSmsNotificationPreference = false;
  static const defaultAppNotificationPreference = false;
}
