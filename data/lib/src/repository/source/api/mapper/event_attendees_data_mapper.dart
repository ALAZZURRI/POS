import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../events/models/remote_event_attendees_model.dart';

@Injectable()
class EventAttendeesDataMapper
    extends BaseDataMapper<RemoteEventAttendeesModel, EventAttendeesEntity> {
  EventAttendeesDataMapper();

  @override
  EventAttendeesEntity mapToEntity(RemoteEventAttendeesModel? data) {
    return EventAttendeesEntity(
      eventAttendeeId:
          data?.eventAttendeeId ?? EventAttendeesEntity.defaultEventAttendeeId,
      eventId: data?.eventId ?? EventAttendeesEntity.defaultEventId,
      userId: data?.userId ?? EventAttendeesEntity.defaultUserId,
      userName: data?.userName ?? EventAttendeesEntity.defaultUserName,
      userImage: data?.userImage ?? EventAttendeesEntity.defaultUserImage,
    );
  }
}
