import 'dart:async';

abstract class AuthRepository {
  bool get isLoggedIn;

  bool get isFirstLaunchApp;

  bool get isFirstLogin;

  Future<void> login({
    required String email,
    required String password,
  });

   FutureOr<Object?> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<void> sendOTP({required String email});

  Future<void> verifyToken({
    required String email,
    required String token,
  });

  Future<void> forgetPassword({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<void> clearCurrentUserData();

  Future<bool> saveIsFirstLogin(bool isFirstLogin);

  Future<bool> saveIsFirstLaunchApp(bool isFirstLaunchApp);

  Future<void> saveAccessToken(String accessToken);

  Future<void> saveUserId(String userId);
}
