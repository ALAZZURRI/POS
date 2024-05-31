import 'dart:async';
import 'dart:io';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';

@Injectable()
@LazySingleton()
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

    on<CoverImageFileChangedCreateCommunity>(
      _onCoverImageFileChangedCreateCommunity,
      transformer: distinct(),
    );

    on<LogoImageFileChangedCreateCommunity>(
      _onLogoImageFileChangedCreateCommunity,
      transformer: distinct(),
    );

    on<CreateCommunityButtonPressed>(
      _onCreateCommunityButtonPressed,
      transformer: log(),
    );
  }

  final CreateCommunityUseCase _createCommunityUseCase;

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

  void _onCoverImageFileChangedCreateCommunity(
      CoverImageFileChangedCreateCommunity event,
      Emitter<CreateCommunityState> emit) {
    emit(state.copyWith(
      coverImage: event.imageFile,
      onPageError: '',
    ));
  }

  void _onLogoImageFileChangedCreateCommunity(
      LogoImageFileChangedCreateCommunity event,
      Emitter<CreateCommunityState> emit) {
    emit(state.copyWith(
      logoImage: event.imageFile,
      onPageError: '',
    ));
  }

  FutureOr<void> _onCreateCommunityButtonPressed(
      CreateCommunityButtonPressed event,
      Emitter<CreateCommunityState> emit) async {
    return runBlocCatching(
      action: () async {
        var coverImage;
        var logoImage;

        if (state.coverImage != null) {
          coverImage = File(state.coverImage!.path);
        }

        if (state.logoImage != null) {
          logoImage = File(state.logoImage!.path);
        }

        await _createCommunityUseCase.execute(CreateCommunityInput(
          title: state.title,
          about: state.about,
          coverImage: coverImage,
          logoImage: logoImage,
        ));

           await navigator.pop<bool>(
                        result: true, useRootNavigator: true);

        // final x = await navigator.showDialog(
        //     AppPopupInfo.successDialog(
        //       message: S.current.create_community_sucess_desc,
        //       onNeutralButtonPressed: Func0(() => () async {
                 
        //           }),
        //       onPositiveButtonPressed: Func0(() => () async {
        //             await navigator.pop<bool>(
        //                 result: true, useRootNavigator: true);
        //           }),
        //     ),
        //     useRootNavigator: true);
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
