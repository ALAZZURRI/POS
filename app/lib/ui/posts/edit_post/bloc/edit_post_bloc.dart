import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class EditPostBloc extends BaseBloc<EditPostEvent, EditPostState> {
  EditPostBloc(this._createPostUseCase) : super(const EditPostState()) {
    on<EditContentTextFieldChanged>(
      _onEditContentTextFieldChanged,
      transformer: distinct(),
    );

    on<EditLocationTextFieldChanged>(
      _onEditLocationTextFieldChanged,
      transformer: distinct(),
    );

    on<EditPostImageFileChanged>(
      _onEditPostImageFileChanged,
      transformer: distinct(),
    );

    on<EditPrivacySettingChanged>(
      _onEditPrivacySettingChanged,
      transformer: distinct(),
    );

    on<EditPostButtonPressed>(
      _onEditPostButtonPressed,
      transformer: log(),
    );
  }

  final EditPostUseCase _createPostUseCase;

  // bool _isEditPostButtonEnabled(String email, String password) {
  //   return email.isNotEmpty && password.isNotEmpty;
  // }

  void _onEditContentTextFieldChanged(
      EditContentTextFieldChanged event, Emitter<EditPostState> emit) {
    emit(state.copyWith(
      content: event.content,
      onPageError: '',
    ));
  }

  void _onEditLocationTextFieldChanged(
      EditLocationTextFieldChanged event, Emitter<EditPostState> emit) {
    emit(state.copyWith(
      location: event.location,
      onPageError: '',
    ));
  }

  void _onEditPostImageFileChanged(
      EditPostImageFileChanged event, Emitter<EditPostState> emit) {
    emit(state.copyWith(
      image: event.imageFile,
      onPageError: '',
    ));
  }

  void _onEditPrivacySettingChanged(
      EditPrivacySettingChanged event, Emitter<EditPostState> emit) {
    emit(state.copyWith(
      privacySetting: event.privacySetting,
      onPageError: '',
    ));
  }

  FutureOr<void> _onEditPostButtonPressed(
      EditPostButtonPressed event, Emitter<EditPostState> emit) {
    return runBlocCatching(
      action: () async {
        await _createPostUseCase.execute(EditPostInput(
            id: event.id,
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
