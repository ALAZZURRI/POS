import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../app.dart';

@LazySingleton()
class AppBloc extends BaseBloc<AppEvent, AppState> {
  AppBloc() : super(const AppState()) {
    on<IsLoggedInStatusChanged>(
      _onIsLoggedInStatusChanged,
      transformer: log(),
    );
    
    on<AppInitiated>(
      _onAppInitiated,
      transformer: log(),
    );
  }


  
  void _onIsLoggedInStatusChanged(IsLoggedInStatusChanged event, Emitter<AppState> emit) {
    emit(state.copyWith(isLoggedIn: event.isLoggedIn));
  }
  
  
  Future<void> _onAppInitiated(AppInitiated event, Emitter<AppState> emit) async {
    await runBlocCatching(
      action: () async {
        // final output = _getInitialAppDataUseCase.execute(const GetInitialAppDataInput());
        // _updateThemeSetting(output.isDarkMode);
        emit(state.copyWith(
          isLoggedIn: true,
        ));
      },
    );
  }
  

}
