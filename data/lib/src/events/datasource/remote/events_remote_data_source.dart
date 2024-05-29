import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../../data.dart';
import '../../../repository/source/api/mapper/event_attendees_data_mapper.dart';
import '../../../repository/source/api/mapper/events_mapper.dart';

@LazySingleton(as: EventsRemoteDataSource)
class EventsRemoteDataSourceImpl implements EventsRemoteDataSource {
  EventsRemoteDataSourceImpl(this._appApiService, this._eventsDataMapper,
      this._appPreferences, this._eventAttendeesDataMapper);

  final AppApiService _appApiService;
  final AppPreferences _appPreferences;

  final EventsDataMapper _eventsDataMapper;
  final EventAttendeesDataMapper _eventAttendeesDataMapper;

  @override
  Future<PagedList<EventEntity>> getEventList(
      {required int page,
      required int? limit,
      String? title,
      String? countryId,
      String? cityId}) async {
    final response =
        await _appApiService.getEventsList(pageNumber: page, pageSize: limit);
    return PagedList(data: _eventsDataMapper.mapToListEntity(response?.data));
  }

  @override
  Future<List<EventEntity>> getUpComingEventList() async {
    final response =
        await _appApiService.getEventsList(pageNumber: 1, pageSize: 10);
    return _eventsDataMapper.mapToListEntity(response?.data);
  }

  @override
  Future<PagedList<EventAttendeesEntity>> getEventAttendeesById(
      {required int page, required int? limit, required String eventId}) async {
    final response = await _appApiService.getEventAttendeesById(
        pageNumber: page,
        pageSize: PagingConstants.itemsPerPage,
        eventId: eventId);
    return PagedList(
        data: _eventAttendeesDataMapper.mapToListEntity(response?.data));
  }

  @override
  FutureOr<Object?> enrollEvent({required String eventId}) async {
    final result = await _appApiService.enrollEvent(
        eventId: eventId, userId: await _appPreferences.userId);
    return result?.data;
  }

  @override
  FutureOr<Object?> leaveFromEvent({required String eventId}) async {
    final result = await _appApiService.leaveFromEvent(eventId: eventId);
    return result?.data;
  }
}

abstract class EventsRemoteDataSource {
  Future<PagedList<EventEntity>> getEventList(
      {required int page,
      required int? limit,
      String? title,
      String? countryId,
      String? cityId});

  Future<List<EventEntity>> getUpComingEventList();

  Future<PagedList<EventAttendeesEntity>> getEventAttendeesById(
      {required int page, required int? limit, required String eventId});

  FutureOr<Object?> enrollEvent({required String eventId});

  FutureOr<Object?> leaveFromEvent({required String eventId});
}
