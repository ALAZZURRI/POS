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
      saveIsFirstLogin(true),
      saveUserId(response?.id ?? '')

      // saveUserPreference(
      //   User(
      //     id: response?.data?.id ?? -1,
      //     email: response?.data?.email ?? '',
      //   ),
      // ),
    ]);
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _authRemoteDataSource.changePassword(
        currentPassword: currentPassword, newPassword: newPassword);
  }

  @override
  Future<void> sendOTP({required String email}) async {
    await _authRemoteDataSource.sendOTP(email: email);
  }

  @override
  Future<void> verifyToken(
      {required String email, required String token}) async {
    await _authRemoteDataSource.verifyToken(email: email, token: token);
  }

  @override
  Future<void> forgetPassword(
      {required String email, required String password}) async {
    await _authRemoteDataSource.forgetPassword(
        email: email, password: password);
  }

  @override
  Future<void> clearCurrentUserData() =>
      _authLocalDataSource.clearCurrentUserData();

  @override
  Future<void> saveAccessToken(String accessToken) =>
      _authLocalDataSource.saveAccessToken(accessToken);

  @override
  Future<void> logout() async {
    await _authLocalDataSource.clearCurrentUserData();
  }

  @override
  Future<void> saveUserId(String userId) async {
    await _authLocalDataSource.saveUserId(userId);
  }
}
