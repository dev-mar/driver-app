class DriverRealtimeException implements Exception {
  const DriverRealtimeException(this.code);

  final String code;

  @override
  String toString() => 'DriverRealtimeException($code)';
}
