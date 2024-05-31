import 'dart:async';
import 'dart:io';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class EditCommunityBloc
    extends BaseBloc<EditCommunityEvent, EditCommunityState> {
  EditCommunityBloc(this._createCommunityUseCase)
      : super(const EditCommunityState()) {
    on<EditTitleTextFieldChanged>(
      _onEditTitleTextFieldChanged,
      transformer: distinct(),
    );

    on<EditAboutTextFieldChanged>(
      _onEditAboutTextFieldChanged,
      transformer: distinct(),
    );

    on<EditCoverImageFileChanged>(
      _onEditCoverImageFileChanged,
      transformer: distinct(),
    );

    on<EditLogoImageFileChanged>(
      _onEditLogoImageFileChanged,
      transformer: distinct(),
    );

    on<EditCommunityButtonPressed>(
      _onEditCommunityButtonPressed,
      transformer: log(),
    );
  }

  final EditCommunityUseCase _createCommunityUseCase;

  // bool _isEditCommunityButtonEnabled(String email, String password) {
  //   return email.isNotEmpty && password.isNotEmpty;
  // }

  void _onEditTitleTextFieldChanged(
      EditTitleTextFieldChanged event, Emitter<EditCommunityState> emit) {
    emit(state.copyWith(
      title: event.title,
      onPageError: '',
    ));
  }

  void _onEditAboutTextFieldChanged(
      EditAboutTextFieldChanged event, Emitter<EditCommunityState> emit) {
    emit(state.copyWith(
      about: event.about,
      onPageError: '',
    ));
  }

  void _onEditCoverImageFileChanged(
      EditCoverImageFileChanged event, Emitter<EditCommunityState> emit) {
    emit(state.copyWith(
      coverImage: event.imageFile,
      onPageError: '',
    ));
  }

  void _onEditLogoImageFileChanged(
      EditLogoImageFileChanged event, Emitter<EditCommunityState> emit) {
    emit(state.copyWith(
      logoImage: event.imageFile,
      onPageError: '',
    ));
  }

  FutureOr<void> _onEditCommunityButtonPressed(
      EditCommunityButtonPressed event, Emitter<EditCommunityState> emit) {
    return runBlocCatching(
      action: () async {
        await _createCommunityUseCase.execute(EditCommunityInput(
          id: event.id,
          title: state.title,
          about: state.about,
          coverImage: File(state.coverImage!.path),
          logoImage: File(state.logoImage!.path),
        ));
        await navigator.popAndPush(const AppRouteInfo.communities());
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
