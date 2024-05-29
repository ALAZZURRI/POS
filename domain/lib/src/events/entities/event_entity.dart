import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain.dart';

part 'event_entity.freezed.dart';

@freezed
class EventEntity with _$EventEntity {
  const factory EventEntity({
    @Default(EventEntity.defaultId) String eventId,
    @Default(EventEntity.defaultTitle) String title,
    @Default(EventEntity.defaultAbout) String about,
    @Default(EventEntity.defaultEventDateTime) DateTime? eventDateTime,
    @Default(EventEntity.defaultCountryName) String countryName,
    @Default(EventEntity.defaultCityName) String cityName,
    @Default(EventEntity.defaultAddress) String address,
    @Default(EventEntity.defaultUserName) String userName,
    @Default(EventEntity.defaultUserId) String userId,
    @Default(EventEntity.defaultCoverImageName) String coverImageName,
    @Default(EventEntity.defaultisEnroledEvent) bool isEnroledEvent,
    @Default(EventEntity.defaultEventAttendees)
    List<EventAttendeesEntity> eventAttendees,
  }) = _EventEntity;

  static const defaultId = '';
  static const defaultTitle = '';
  static const defaultAbout = '';
  static const DateTime? defaultEventDateTime = null;
  static const defaultCountryName = '';
  static const defaultCityName = '';
  static const defaultAddress = '';
  static const defaultUserName = '';
  static const defaultUserId = '';
  static const defaultCoverImageName = '';
  static const defaultisEnroledEvent = false;
  static const List<EventAttendeesEntity> defaultEventAttendees = [];
}
