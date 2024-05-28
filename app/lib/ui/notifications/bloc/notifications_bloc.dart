import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'notifications.dart';

@Injectable()
class NotificationsBloc
    extends BaseBloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc() : super(const NotificationsState()) {
    on<NotificationsScreenInitiated>(
      _onNotificationsScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onNotificationsScreenInitiated(
      NotificationsScreenInitiated event, Emitter<NotificationsState> emit) {}
}
