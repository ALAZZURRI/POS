import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_notification_preference_model.freezed.dart';
part 'remote_notification_preference_model.g.dart';

@freezed
class RemoteNotificationPreferenceModel with _$RemoteNotificationPreferenceModel {
  const RemoteNotificationPreferenceModel._();

  const factory RemoteNotificationPreferenceModel({
    @JsonKey(name: 'emailNotificationPreference')
    bool? emailNotificationPreference,
    @JsonKey(name: 'smsNotificationPreference') bool? smsNotificationPreference,
    @JsonKey(name: 'appNotificationPreference') bool? appNotificationPreference,
  }) = _RemoteNotificationPreferenceModel;

  factory RemoteNotificationPreferenceModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteNotificationPreferenceModelFromJson(json);
}
