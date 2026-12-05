import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/api/api_models.dart';

/// The server says `mf.module.collections`, the features ask for `module.collections`: both must work.
void main() {
  test('server flag keys lose the mf. prefix; the app spelling is kept', () {
    expect(normalizeFlags({'mf.module.customers': true, 'mf.module.cash': false, 'module.visits': true}), {
      'module.customers': true,
      'module.cash': false,
      'module.visits': true,
    });
    expect(normalizeFlags(null), isNull);
  });

  test('a login answer from the MF server turns the features on', () {
    final r = LoginResponse.fromJson({
      'accessToken': 'a',
      'refreshToken': 'r',
      'user': {
        'id': 'u1',
        'name': {'bn': 'কর্মী'},
        'role': 'mf_field_staff',
        'permissions': ['mf.collection.record'],
        'flags': {'mf.module.collections': true, 'mf.module.reports': false},
      },
    });
    expect(r.flags['module.collections'], isTrue);
    expect(r.flags['module.reports'], isFalse);
    expect(r.flags.containsKey('mf.module.collections'), isFalse);
  });

  test('server settings lose the mf. prefix too, and the hotline keeps its short name', () {
    final s = normalizeSettings({'mf.location.sampling': {'a': 1}, 'mf.geofenceRadiusM': 150, 'mf.org.hotline': '09600000000', 'plain': 1})!;
    expect(s['location.sampling'], {'a': 1});
    expect(s['geofenceRadiusM'], 150);
    expect(s['hotline'], '09600000000');
    expect(s['plain'], 1);
    expect(normalizeSettings(null), isNull);
  });
}
