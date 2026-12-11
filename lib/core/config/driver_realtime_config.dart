import 'driver_backend_config.dart';

class DriverRealtimeConfig {
  DriverRealtimeConfig._();

  static String get socketUrl => DriverBackendConfig.baseUrl;

  static const String socketPath = '/socket.io/';

  static const int locationUpdateSeconds = 5;
}
