import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';

@Injectable()
class ChangePasswordBloc
    extends BaseBloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordBloc(this._changePasswordUseCase)
      : super(const ChangePasswordState()) {
    on<CurrentPasswordTextFieldChangedChangePasswordEvent>(
      _onCurrentPasswordTextFieldChanged,
      transformer: distinct(),
    );

    on<PasswordTextFieldChangedChangePasswordEvent>(
      _onPasswordTextFieldChangedChangePassword,
      transformer: distinct(),
    );

    on<ConfirmPasswordTextFieldChangedChangePasswordEvent>(
      _onConfirmPasswordTextFieldChangedChangePassword,
      transformer: distinct(),
    );

    on<ChnagePasswordButtonPressed>(
      _onChangePassworButtonPressed,
      transformer: log(),
    );
  }

  final ChangePasswordUseCase _changePasswordUseCase;

  void _onCurrentPasswordTextFieldChanged(
      CurrentPasswordTextFieldChangedChangePasswordEvent event,
      Emitter<ChangePasswordState> emit) {
    emit(state.copyWith(
      currentPassword: event.currentPassword,
      onPageError: '',
    ));
  }

  void _onPasswordTextFieldChangedChangePassword(
      PasswordTextFieldChangedChangePasswordEvent event,
      Emitter<ChangePasswordState> emit) {
    emit(state.copyWith(
      password: event.password,
      onPageError: '',
    ));
  }

  void _onConfirmPasswordTextFieldChangedChangePassword(
      ConfirmPasswordTextFieldChangedChangePasswordEvent event,
      Emitter<ChangePasswordState> emit) {
    emit(state.copyWith(
      confirmPassword: event.confirmPassword,
      onPageError: '',
    ));
  }

  FutureOr<void> _onChangePassworButtonPressed(
      ChnagePasswordButtonPressed event, Emitter<ChangePasswordState> emit) {
    return runBlocCatching(
      action: () async {
        await _changePasswordUseCase.execute(ChangePasswordInput(
          currentPassword: state.currentPassword,
          newPassword: state.password,
          confirmPassword: state.confirmPassword,
        ));
        await navigator.showDialog(
          AppPopupInfo.successDialog(
            title: S.current.leave_lable,
            message: S.current.delete_community_desc,
            onPositiveButtonPressed: Func0(() async {
              await navigator.pop();
            }),
            onNeutralButtonPressed: Func0(() async {
              await navigator.pop();
            }),
          ),
        );
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
