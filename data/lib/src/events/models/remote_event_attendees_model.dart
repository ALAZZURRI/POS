import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_event_attendees_model.freezed.dart';
part 'remote_event_attendees_model.g.dart';

@freezed
class RemoteEventAttendeesModel with _$RemoteEventAttendeesModel {
  const RemoteEventAttendeesModel._();

  const factory RemoteEventAttendeesModel(
          {@JsonKey(name: 'eventAttendeeId') String? eventAttendeeId,
          @JsonKey(name: 'eventId') String? eventId,
          @JsonKey(name: 'userId') String? userId,
          @JsonKey(name: 'userName') String? userName,
          @JsonKey(name: 'userImage') String? userImage}) =
      _RemoteEventAttendeesModel;

  factory RemoteEventAttendeesModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteEventAttendeesModelFromJson(json);
}
