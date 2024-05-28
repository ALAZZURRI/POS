import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class CreateCommunityBloc
    extends BaseBloc<CreateCommunityEvent, CreateCommunityState> {
  CreateCommunityBloc(this._createCommunityUseCase)
      : super(const CreateCommunityState()) {
    on<TitleTextFieldChanged>(
      _onTitleTextFieldChanged,
      transformer: distinct(),
    );

    on<AboutTextFieldChanged>(
      _onAboutTextFieldChanged,
      transformer: distinct(),
    );

    on<ImageFileChanged>(
      _onImageFileChanged,
      transformer: distinct(),
    );

    on<CreateCommunityButtonPressed>(
      _onCreateCommunityButtonPressed,
      transformer: log(),
    );
  }

  final CreateCommunityUseCase _createCommunityUseCase;

  // bool _isCreateCommunityButtonEnabled(String email, String password) {
  //   return email.isNotEmpty && password.isNotEmpty;
  // }

  void _onTitleTextFieldChanged(
      TitleTextFieldChanged event, Emitter<CreateCommunityState> emit) {
    emit(state.copyWith(
      title: event.title,
      onPageError: '',
    ));
  }

  void _onAboutTextFieldChanged(
      AboutTextFieldChanged event, Emitter<CreateCommunityState> emit) {
    emit(state.copyWith(
      about: event.about,
      onPageError: '',
    ));
  }

  void _onImageFileChanged(
      ImageFileChanged event, Emitter<CreateCommunityState> emit) {
    emit(state.copyWith(
      image: event.imageFile,
      onPageError: '',
    ));
  }

  FutureOr<void> _onCreateCommunityButtonPressed(
      CreateCommunityButtonPressed event, Emitter<CreateCommunityState> emit) {
    return runBlocCatching(
      action: () async {
        await _createCommunityUseCase.execute(CreateCommunityInput(
            title: state.title, about: state.about, coverImage: state.image));
        await navigator.pop(result: true);
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
