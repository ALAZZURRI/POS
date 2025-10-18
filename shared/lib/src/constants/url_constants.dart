import '../../shared.dart';

class UrlConstants {
  const UrlConstants._();

  static String get appApiBaseUrl {
    switch (EnvConstants.flavor) {
      case Flavor.develop:
        return 'https://api.escuelajs.co/api/v1/auth/';
      case Flavor.qa:
        return 'https://api.escuelajs.co/api/v1/auth/';
      case Flavor.staging:
        return 'https://api.escuelajs.co/api/v1/auth/';
      case Flavor.production:
        return 'https://api.escuelajs.co/api/v1/auth/';
    }
  }
}
