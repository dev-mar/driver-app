import '../storage/driver_secure_storage.dart';

class DriverMustChangePasswordGate {
  DriverMustChangePasswordGate._();

  static const String storageKey = 'driver_must_change_password';

  static bool flagTrue(dynamic value) {
    return value == true ||
        value == 'true' ||
        value == 1 ||
        value == '1';
  }

  static Future<bool?> readLocal() async {
    final raw = await DriverSecureStorage.read(storageKey);
    if (raw == null || raw.isEmpty) return null;
    return flagTrue(raw);
  }

  static Future<void> setRequired(bool value) async {
    await DriverSecureStorage.write(storageKey, value ? '1' : '0');
  }

  static Future<void> persistFromPayload(Map<String, dynamic>? payload) async {
    if (payload == null) return;
    await setRequired(flagTrue(payload['must_change_password']));
  }

  static Future<void> clear() => setRequired(false);

  static Future<bool> needsChange() async {
    return await readLocal() == true;
  }
}
