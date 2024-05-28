import 'dart:async';

import '../../base/entity/paged_list.dart';
import '../entities/event_attendees_entity.dart';
import '../entities/event_entity.dart';

abstract class EventsRepository {
  Future<PagedList<EventEntity>> getEventList(
      {required int page,
      required int? limit,
      String? title,
      String? countryId,
      String? cityId});

  Future<PagedList<EventEntity>> getEventListById({
    required String userId,
    required int page,
    required int? limit,
  });

  Future<List<EventEntity>> getUpComingEventList();

  Future<PagedList<EventAttendeesEntity>> getEventAttendeesById(
      {required int page, required int? limit, required String eventId});

  FutureOr<Object?> enrollEvent(
      {required String eventId});

  FutureOr<Object?> leaveFromEvent(
      {required String eventId});
}
