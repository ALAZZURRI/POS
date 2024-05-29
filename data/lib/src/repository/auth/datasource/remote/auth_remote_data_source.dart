import 'dart:async';

import 'package:injectable/injectable.dart';

import '../../../../../data.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._appApiService);

  final AppApiService _appApiService;

  @override
  FutureOr<ApiAuthResponseData?> login({
    required String email,
    required String password,
  }) async {
    final result = await _appApiService.login(email: email, password: password);
    return result?.data;
  }

  @override
  FutureOr<Object?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final result = await _appApiService.changePassword(
        currentPassword: currentPassword, newPassword: newPassword);
    return result?.data;
  }

  @override
  FutureOr<ApiAuthResponseData2?> sendOTP({required String email}) async {
    final result = await _appApiService.sendOTP(email: email);
    return result?.data;
  }

  @override
  FutureOr<ApiAuthResponseData?> verifyToken({
    required String email,
    required String token,
  }) async {
    final result = await _appApiService.verifyToken(email: email, token: token);
    return result?.data;
  }

  @override
  FutureOr<ApiAuthResponseData?> forgetPassword({
    required String email,
    required String password,
  }) async {
    final result =
        await _appApiService.forgetPassword(email: email, password: password);
    return result?.data;
  }
}

abstract class AuthRemoteDataSource {
  FutureOr<ApiAuthResponseData?> login({
    required String email,
    required String password,
  });
  FutureOr<Object?> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  FutureOr<ApiAuthResponseData2?> sendOTP({required String email});

  FutureOr<ApiAuthResponseData?> verifyToken({
    required String email,
    required String token,
  });

  FutureOr<ApiAuthResponseData?> forgetPassword({
    required String email,
    required String password,
  });
}
