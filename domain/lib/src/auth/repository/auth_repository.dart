import 'dart:async';

abstract class AuthRepository {
  bool get isLoggedIn;

  bool get isFirstLaunchApp;

  bool get isFirstLogin;

  Future<void> login({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<bool> saveIsFirstLogin(bool isFirstLogin);

  Future<bool> saveIsFirstLaunchApp(bool isFirstLaunchApp);

  Future<void> saveAccessToken(String accessToken);

}
