import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../events/models/remote_event_model.dart';
import 'event_attendees_data_mapper.dart';

@Injectable()
class EventsDataMapper extends BaseDataMapper<RemoteEventModel, EventEntity> {
  EventsDataMapper(this._eventAttendeesDataMapper);

  final EventAttendeesDataMapper _eventAttendeesDataMapper;

  @override
  EventEntity mapToEntity(RemoteEventModel? data) {
    return EventEntity(
      eventId: data?.eventId ?? EventEntity.defaultId,
      title: data?.title ?? EventEntity.defaultTitle,
      about: data?.about ?? EventEntity.defaultAbout,
      countryName: data?.countryName ?? EventEntity.defaultCountryName,
      eventDateTime: data?.eventDateTime ?? DateTime.now(),
      cityName: data?.cityName ?? EventEntity.defaultCityName,
      address: data?.address ?? EventEntity.defaultAddress,
      userName: data?.userName ?? EventEntity.defaultUserName,
      userId: data?.userId ?? EventEntity.defaultUserId,
      coverImageName: data?.coverImageName ?? EventEntity.defaultCoverImageName,
      isEnroledEvent: data?.isEnroledEvent ?? EventEntity.defaultisEnroledEvent,
      eventAttendees: _eventAttendeesDataMapper
          .mapToListEntity(data?.eventAttendees),
    );
  }
}
