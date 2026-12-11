import '../../features/session/driver_operational_profile.dart';

class DriverRegistrationResumeGate {
  DriverRegistrationResumeGate._();

  static const wizardLocation = '/register?resumeAfterLogin=1';
  static const vehicleFormLocation = '/register?addVehicleOnly=1';

  static DateTime? _until;
  static DriverOperationalProfile? _profile;
  static bool _fetchFailed = false;

  static bool _skipVehicleFormThisSession = false;

  static void invalidate({bool resetVehicleFormSkip = false}) {
    _until = null;
    _profile = null;
    _fetchFailed = false;
    DriverOperationalProfile.invalidateCaches();
    if (resetVehicleFormSkip) {
      _skipVehicleFormThisSession = false;
    }
  }

  static void skipVehicleFormThisSession() {
    _skipVehicleFormThisSession = true;
  }

  static Future<DriverOperationalProfile?> _loadProfile() async {
    final now = DateTime.now();
    if (_until != null && now.isBefore(_until!)) {
      if (_fetchFailed) return null;
      if (_profile != null) return _profile;
    }
    try {
      _profile = await DriverOperationalProfile.fetch();
      _fetchFailed = false;
      _until = now.add(const Duration(seconds: 15));
      return _profile;
    } catch (_) {
      _profile = null;
      _fetchFailed = true;
      _until = now.add(const Duration(seconds: 5));
      return null;
    }
  }

  static bool _wizardNeeded(DriverOperationalProfile p) {
    var need = p.needsResumeRegistration;

    final s = p.suggestedClientStep;
    if (need && s != null && s >= 4) {
      need = false;
    }
    return need;
  }

  static Future<bool> needsResume() async {
    final p = await _loadProfile();
    if (p == null) return false;
    return _wizardNeeded(p);
  }

  static Future<bool> needsVehicleFormAutoOpen() async {
    if (_skipVehicleFormThisSession) return false;
    final p = await _loadProfile();
    if (p == null) return false;
    if (_wizardNeeded(p)) return false;
    return p.needsVehicleRegistration;
  }

  static Future<String> nextPostAuthLocation() async {
    if (await needsResume()) return wizardLocation;
    return '/home';
  }

  static Future<String?> registerRedirectFrom(String location) async {
    if (location.startsWith('/register')) return null;
    if (await needsResume()) return wizardLocation;
    return null;
  }
}
