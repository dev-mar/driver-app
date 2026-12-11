import 'package:flutter_test/flutter_test.dart';
import 'package:texi_driver_app/features/registration/driver_registration_models.dart';
import 'package:texi_driver_app/features/registration/operating_country.dart';

GeoCountry country({
  required int id,
  required String name,
  required String iso,
  bool? operating,
  int? phoneMinDigits,
  int? phoneMaxDigits,
  String? phoneLocalPattern,
}) {
  return GeoCountry(
    id: id,
    name: name,
    isoCode: iso,
    phoneCode: iso == 'BO' ? '591' : '57',
    operating: operating,
    phoneMinDigits: phoneMinDigits,
    phoneMaxDigits: phoneMaxDigits,
    phoneLocalPattern: phoneLocalPattern,
  );
}

void main() {
  test('sin bandera operativa la lista sigue siendo solo Bolivia', () {
    final visible = visibleDriverRegistrationCountries([
      country(id: 5, name: 'Colombia', iso: 'CO'),
      country(id: 1, name: 'Bolivia', iso: 'BO'),
      country(id: 2, name: 'Brasil', iso: 'BR'),
    ]);
    expect(visible.map((c) => c.isoCode), ['BO']);
  });

  test('con bandera, Bolivia queda aunque el API la marque apagada', () {
    final visible = visibleDriverRegistrationCountries([
      country(id: 1, name: 'Bolivia', iso: 'BO', operating: false),
      country(id: 5, name: 'Colombia', iso: 'CO', operating: false),
    ]);
    expect(visible.map((c) => c.isoCode), ['BO']);
  });

  test('un país marcado operativo se suma y Bolivia sigue', () {
    final visible = visibleDriverRegistrationCountries([
      country(id: 5, name: 'Colombia', iso: 'CO', operating: true),
      country(id: 1, name: 'Bolivia', iso: 'BO', operating: true),
      country(id: 2, name: 'Brasil', iso: 'BR', operating: false),
    ]);
    expect(visible.map((c) => c.isoCode).toList(), ['CO', 'BO']);
  });

  test('Bolivia conserva el teléfono de 8 dígitos aunque la ficha venga vacía', () {
    final bolivia = country(
      id: 1,
      name: 'Bolivia',
      iso: 'BO',
      operating: true,
      phoneLocalPattern: r'^[0-9]{4}$',
      phoneMinDigits: 4,
      phoneMaxDigits: 4,
    );
    final rule = phoneRuleForRegistration(bolivia);
    expect(countryRegistrationIsOpen(bolivia), isTrue);
    expect(rule?.minDigits, 8);
    expect(localPhoneMatchesRule('71234567', rule!), isTrue);
    expect(localPhoneMatchesRule('41234567', rule), isFalse);
    expect(localPhoneMatchesRule('1234', rule), isFalse);
  });

  test('un país operativo usa su propia regla y sin regla no abre el alta', () {
    final colombia = country(
      id: 5,
      name: 'Colombia',
      iso: 'CO',
      operating: true,
      phoneMinDigits: 10,
      phoneMaxDigits: 10,
      phoneLocalPattern: r'^3[0-9]{9}$',
    );
    final rule = phoneRuleForRegistration(colombia);
    expect(countryRegistrationIsOpen(colombia), isTrue);
    expect(localPhoneMatchesRule('3001234567', rule!), isTrue);
    expect(localPhoneMatchesRule('71234567', rule), isFalse);

    final withoutRule = country(
      id: 5,
      name: 'Colombia',
      iso: 'CO',
      operating: true,
    );
    expect(phoneRuleForRegistration(withoutRule), isNull);
    expect(countryRegistrationIsOpen(withoutRule), isFalse);

    final inactive = country(
      id: 5,
      name: 'Colombia',
      iso: 'CO',
      operating: false,
      phoneMinDigits: 10,
      phoneMaxDigits: 10,
      phoneLocalPattern: r'^3[0-9]{9}$',
    );
    expect(countryRegistrationIsOpen(inactive), isFalse);
  });

  test('el ingreso con +591 sigue en 8 dígitos y otro país usa su regla', () {
    expect(loginLocalPhoneMatches(raw: '71234567', dialCode: '+591'), isTrue);
    expect(loginLocalPhoneMatches(raw: '41234567', dialCode: '591'), isFalse);
    expect(loginLocalPhoneMatches(raw: '71234567'), isTrue);

    final colombia = country(
      id: 5,
      name: 'Colombia',
      iso: 'CO',
      operating: true,
      phoneMinDigits: 10,
      phoneMaxDigits: 10,
      phoneLocalPattern: r'^3[0-9]{9}$',
    );
    expect(
      loginLocalPhoneMatches(
        raw: '3001234567',
        dialCode: '+57',
        countries: [colombia],
      ),
      isTrue,
    );
    expect(
      loginLocalPhoneMatches(
        raw: '71234567',
        dialCode: '+57',
        countries: [colombia],
      ),
      isFalse,
    );
    expect(loginLocalPhoneMatches(raw: '3001234567', dialCode: '+57'), isFalse);
    expect(
      driverLoginOffersCountryChoice([
        country(id: 1, name: 'Bolivia', iso: 'BO', operating: true),
      ]),
      isFalse,
    );
    expect(
      driverLoginOffersCountryChoice([
        country(id: 1, name: 'Bolivia', iso: 'BO', operating: true),
        colombia,
      ]),
      isTrue,
    );
  });
}
