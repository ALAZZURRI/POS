import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/local/auth_local_data_source.dart';
import '../datasource/remote/auth_remote_data_source.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._authRemoteDataSource, this._authLocalDataSource);

  final AuthRemoteDataSource _authRemoteDataSource;

  final AuthLocalDataSource _authLocalDataSource;

  @override
  bool get isLoggedIn => _authLocalDataSource.isLoggedIn;

  @override
  bool get isFirstLogin => _authLocalDataSource.isFirstLogin;

  @override
  bool get isFirstLaunchApp => _authLocalDataSource.isFirstLaunchApp;

  @override
  Future<bool> saveIsFirstLogin(bool isFirstLogin) {
    return _authLocalDataSource.saveIsFirstLogin(isFirstLogin);
  }

  @override
  Future<bool> saveIsFirstLaunchApp(bool isFirstLaunchApp) {
    return _authLocalDataSource.saveIsFirstLaunchApp(isFirstLaunchApp);
  }

  @override
  Future<void> login({
    required String email,
    required String password,
  }) async {
    final response =
        await _authRemoteDataSource.login(email: email, password: password);
    await Future.wait([
      saveAccessToken(response?.accessToken ?? ''),
      saveIsFirstLogin(true)
    ]);
  }

  @override
  Future<void> saveAccessToken(String accessToken) =>
      _authLocalDataSource.saveAccessToken(accessToken);

  @override
  Future<void> logout() async {
    await _authLocalDataSource.clearCurrentUserData();
  }
}
