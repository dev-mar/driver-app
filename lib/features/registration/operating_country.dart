import 'driver_registration_models.dart';

final _nonDigits = RegExp(r'\D');

class DriverRegistrationPhoneRule {
  const DriverRegistrationPhoneRule({
    required this.minDigits,
    required this.maxDigits,
    required this.pattern,
  });

  final int minDigits;
  final int maxDigits;
  final RegExp pattern;
}

final DriverRegistrationPhoneRule kBoliviaDriverPhoneRule =
    DriverRegistrationPhoneRule(
  minDigits: 8,
  maxDigits: 8,
  pattern: RegExp(r'^[567][0-9]{7}$'),
);

DriverRegistrationPhoneRule? _phoneRuleFromProfile(GeoCountry country) {
  final min = country.phoneMinDigits;
  final max = country.phoneMaxDigits;
  final source = country.phoneLocalPattern?.trim() ?? '';
  if (min == null || max == null) return null;
  if (min < 1 || max > 15 || min > max) return null;
  if (source.length < 3 || source.length > 80) return null;
  if (!source.startsWith('^') || !source.endsWith(r'$')) return null;
  try {
    return DriverRegistrationPhoneRule(
      minDigits: min,
      maxDigits: max,
      pattern: RegExp(source),
    );
  } on FormatException {
    return null;
  }
}

DriverRegistrationPhoneRule? phoneRuleForRegistration(GeoCountry country) {
  if (countryIsBolivia(country)) return kBoliviaDriverPhoneRule;
  if (country.operating != true) return null;
  return _phoneRuleFromProfile(country);
}

bool countryRegistrationIsOpen(GeoCountry country) {
  return phoneRuleForRegistration(country) != null;
}

bool localPhoneMatchesRule(String raw, DriverRegistrationPhoneRule rule) {
  final digits = raw.replaceAll(_nonDigits, '');
  if (digits.length < rule.minDigits || digits.length > rule.maxDigits) {
    return false;
  }
  return rule.pattern.hasMatch(digits);
}

bool countryIsBolivia(GeoCountry country) {
  final iso = country.isoCode.trim().toUpperCase();
  if (iso == 'BO' || iso == 'BOL') return true;
  return country.name.trim().toLowerCase() == 'bolivia';
}

List<GeoCountry> visibleDriverRegistrationCountries(List<GeoCountry> list) {
  final knowsOperating = list.any((country) => country.operating != null);
  final selected = <GeoCountry>[];
  final seen = <int>{};
  void add(GeoCountry country) {
    if (seen.add(country.id)) selected.add(country);
  }

  if (!knowsOperating) {
    for (final country in list) {
      if (country.name.trim().toLowerCase() == 'bolivia') add(country);
    }
    return selected;
  }
  for (final country in list) {
    if (country.operating == true || countryIsBolivia(country)) add(country);
  }
  return selected;
}

String countryDialDigits(String? raw) {
  return (raw ?? '').replaceAll(_nonDigits, '');
}

bool loginLocalPhoneMatches({
  required String raw,
  String? dialCode,
  List<GeoCountry> countries = const [],
}) {
  final dial = countryDialDigits(dialCode);
  if (dial.isEmpty || dial == '591') {
    return localPhoneMatchesRule(raw, kBoliviaDriverPhoneRule);
  }
  for (final country in countries) {
    if (countryDialDigits(country.phoneCode) != dial) continue;
    final rule = phoneRuleForRegistration(country);
    if (rule == null) return false;
    return localPhoneMatchesRule(raw, rule);
  }
  return false;
}

List<GeoCountry> driverLoginCountries(List<GeoCountry> list) {
  final open = <GeoCountry>[];
  for (final country in visibleDriverRegistrationCountries(list)) {
    if (countryRegistrationIsOpen(country)) open.add(country);
  }
  return open;
}

bool driverLoginOffersCountryChoice(List<GeoCountry> countries) {
  for (final country in countries) {
    if (!countryIsBolivia(country)) return true;
  }
  return false;
}
