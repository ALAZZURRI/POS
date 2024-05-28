import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/remote/events_remote_data_source.dart';

@LazySingleton(as: EventsRepository)
class EventsRepositoryImpl implements EventsRepository {
  EventsRepositoryImpl(this._eventsRemoteDataSource);

  final EventsRemoteDataSource _eventsRemoteDataSource;

  @override
  Future<PagedList<EventEntity>> getEventList(
      {required int page,
      required int? limit,
      String? title,
      String? countryId,
      String? cityId}) async {
    final response = await _eventsRemoteDataSource.getEventList(
        page: page,
        limit: limit,
        cityId: cityId,
        title: title,
        countryId: countryId);
    return response;
  }

  @override
  Future<PagedList<EventEntity>> getEventListById(
      {required String userId, required int page, required int? limit}) {
    throw UnimplementedError();
  }

  @override
  Future<List<EventEntity>> getUpComingEventList() async {
    return await _eventsRemoteDataSource.getUpComingEventList();
  }

  @override
  Future<PagedList<EventAttendeesEntity>> getEventAttendeesById(
      {required int page, required int? limit, required String eventId}) async {
    final response = await _eventsRemoteDataSource.getEventAttendeesById(
        page: page, limit: limit, eventId: eventId);
    return response;
  }

  @override
  FutureOr<Object?> enrollEvent(
      {required String eventId}) async {
    final response = await _eventsRemoteDataSource.enrollEvent(
        eventId: eventId);
    return response;
  }

  @override
  FutureOr<Object?> leaveFromEvent(
      {required String eventId}) async {
    final response = await _eventsRemoteDataSource.leaveFromEvent(
        eventId: eventId);
    return response;
  }
}
