import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class EditProfileBloc extends BaseBloc<EditProfileEvent, EditProfileState> {
  EditProfileBloc() : super(EditProfileState()) {
    on<EditProfilePageInitiated>(
      _onEditProfileScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onEditProfileScreenInitiated(
      EditProfilePageInitiated event, Emitter<EditProfileState> emit) {
    emit(state.copyWith(profile: event.profile));
  }
}
