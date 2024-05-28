import '../../shared.dart';

class UrlConstants {
  const UrlConstants._();

  /// Url
  static const termUrl = 'https://www.chatwork.com/';
  static const randomUserBaseUrl = 'https://randomuser.me/api/';
  static const imageBaseUrl = 'https://192.168.1.73:5001/api/Upload/';

  static String get appApiBaseUrl {
    switch (EnvConstants.flavor) {
      case Flavor.develop:
        return 'https://192.168.1.73:5001/api';
      case Flavor.qa:
        return 'https://192.168.1.73:5001/api';
      case Flavor.staging:
        return 'https://192.168.1.73:5001/api';
      case Flavor.production:
        return 'hhttps://192.168.1.73:5001/api';
    }
  }
}
