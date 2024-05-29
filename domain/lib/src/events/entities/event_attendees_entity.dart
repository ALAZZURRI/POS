import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_attendees_entity.freezed.dart';

@freezed
class EventAttendeesEntity with _$EventAttendeesEntity {
  const factory EventAttendeesEntity({
    @Default(EventAttendeesEntity.defaultEventAttendeeId)
    String eventAttendeeId,
    @Default(EventAttendeesEntity.defaultEventId) String eventId,
    @Default(EventAttendeesEntity.defaultUserId) String userId,
    @Default(EventAttendeesEntity.defaultUserName) String? userName,
    @Default(EventAttendeesEntity.defaultUserImage) String? userImage,
  }) = _EventAttendeesEntity;

  static const defaultEventAttendeeId = '';
  static const defaultEventId = '';
  static const defaultUserId = '';
  static const defaultUserName = '';
  static const defaultUserImage = '';
}
