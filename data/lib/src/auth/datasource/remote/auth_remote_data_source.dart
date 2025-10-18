import 'dart:async';

import 'package:injectable/injectable.dart';

import '../../../../data.dart';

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
    return result;
  }

}

abstract class AuthRemoteDataSource {
  FutureOr<ApiAuthResponseData?> login({
    required String email,
    required String password,
  });

}
