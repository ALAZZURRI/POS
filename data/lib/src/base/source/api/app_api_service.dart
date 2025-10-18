
import 'package:injectable/injectable.dart';

import '../../../../data.dart';

@LazySingleton()
class AppApiService {
  AppApiService(this._noneAuthAppServerApiClient);

  final NoneAuthAppServerApiClient _noneAuthAppServerApiClient;

  Future<ApiAuthResponseData?> login({
    required String email,
    required String password,
  }) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/login',
      body: {
        'email': email,
        'password': password,
      },
      successResponseMapperType: SuccessResponseMapperType.jsonObject,
      decoder: (json) =>
          ApiAuthResponseData.fromJson(json as Map<String, dynamic>),
    );
  }

}
