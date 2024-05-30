import '../../shared.dart';

class UrlConstants {
  const UrlConstants._();

  /// Url
  static const termUrl = 'https://www.chatwork.com/';
  static const randomUserBaseUrl = 'https://randomuser.me/api/';
  static const imageBaseUrl = 'https://172.16.208.254:5001/api/Upload/';

  static String get appApiBaseUrl {
    switch (EnvConstants.flavor) {
      case Flavor.develop:
        return 'https://172.16.208.254:5001/api';
      case Flavor.qa:
        return 'https://172.16.208.254:5001/api';
      case Flavor.staging:
        return 'https://172.16.208.254:5001/api';
      case Flavor.production:
        return 'hhttps://172.16.208.254:5001/api';
    }
  }
}
