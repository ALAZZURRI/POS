import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class CreatePostBloc extends BaseBloc<CreatePostEvent, CreatePostState> {
  CreatePostBloc(this._createPostUseCase) : super(const CreatePostState()) {
    on<ContentTextFieldChanged>(
      _onContentTextFieldChanged,
      transformer: distinct(),
    );

    on<LocationTextFieldChanged>(
      _onLocationTextFieldChanged,
      transformer: distinct(),
    );

    on<PostImageFileChanged>(
      _onPostImageFileChanged,
      transformer: distinct(),
    );

    on<PrivacySettingChanged>(
      _onPrivacySettingChanged,
      transformer: distinct(),
    );

    on<CreatePostButtonPressed>(
      _onCreatePostButtonPressed,
      transformer: log(),
    );
  }

  final CreatePostUseCase _createPostUseCase;

  // bool _isCreatePostButtonEnabled(String email, String password) {
  //   return email.isNotEmpty && password.isNotEmpty;
  // }

  void _onContentTextFieldChanged(
      ContentTextFieldChanged event, Emitter<CreatePostState> emit) {
    emit(state.copyWith(
      content: event.content,
      onPageError: '',
    ));
  }

  void _onLocationTextFieldChanged(
      LocationTextFieldChanged event, Emitter<CreatePostState> emit) {
    emit(state.copyWith(
      location: event.location,
      onPageError: '',
    ));
  }

  void _onPostImageFileChanged(
      PostImageFileChanged event, Emitter<CreatePostState> emit) {
    emit(state.copyWith(
      image: event.imageFile,
      onPageError: '',
    ));
  }

  void _onPrivacySettingChanged(
      PrivacySettingChanged event, Emitter<CreatePostState> emit) {
    emit(state.copyWith(
      privacySetting: event.privacySetting,
      onPageError: '',
    ));
  }

  FutureOr<void> _onCreatePostButtonPressed(
      CreatePostButtonPressed event, Emitter<CreatePostState> emit) {
    return runBlocCatching(
      action: () async {
        await _createPostUseCase.execute(CreatePostInput(
            content: state.content,
            location: state.location,
            privacySetting: state.privacySetting,
            image: state.image));
        await navigator.pop();
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
