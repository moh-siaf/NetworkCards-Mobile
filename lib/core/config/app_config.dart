abstract final class AppConfig {
  // Android emulator: http://10.0.2.2:8000/api
  // Physical device: use the computer's LAN IP address.
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://192.168.130.191:8000/api/',
  );

  static const connectTimeout = Duration(seconds: 15);
  static const receiveTimeout = Duration(seconds: 20);
}
