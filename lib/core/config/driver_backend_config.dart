import 'driver_app_environment.dart';

class DriverBackendConfig {
  DriverBackendConfig._();

  static String get firebaseAndroidApplicationId => DriverAppEnvironment.isDev
      ? 'com.taxitexi.texi_driver_app.dev'
      : 'com.taxitexi.texi_driver_app';

  static String get baseUrl => DriverAppEnvironment.backendBaseUrl;
}
