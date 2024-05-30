import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../profile/models/remote_notification_preference_model.dart';

@Injectable()
class NotificationPreferenceDataMapper extends BaseDataMapper<
    RemoteNotificationPreferenceModel, NotificationPreferenceEntity> {
  NotificationPreferenceDataMapper();

  @override
  NotificationPreferenceEntity mapToEntity(
      RemoteNotificationPreferenceModel? data) {
    return NotificationPreferenceEntity(
      emailNotificationPreference: data?.emailNotificationPreference ??
          NotificationPreferenceEntity.defaultEmailNotificationPreference,
      smsNotificationPreference: data?.smsNotificationPreference ??
          NotificationPreferenceEntity.defaultSmsNotificationPreference,
      appNotificationPreference: data?.appNotificationPreference ??
          NotificationPreferenceEntity.defaultAppNotificationPreference,
    );
  }
}
