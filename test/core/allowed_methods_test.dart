import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/features/collections/src/domain/collection_rules.dart';

/// FR-MF-070: only the methods the office allows are offered; the server refuses any other.
void main() {
  test('nothing sent: the five methods of the requirements, never "other mobile"', () {
    expect(allowedMethods(const {}), [PaymentMethod.cash, PaymentMethod.bkash, PaymentMethod.nagad, PaymentMethod.rocket, PaymentMethod.bankTransfer]);
  });

  test('the office list wins, in the app order; an unknown name is ignored', () {
    expect(allowedMethods({'collections.methods': ['bkash', 'cash', 'barter']}), [PaymentMethod.cash, PaymentMethod.bkash]);
  });

  test('an empty or broken list falls back to the default', () {
    expect(allowedMethods({'collections.methods': <String>[]}).first, PaymentMethod.cash);
    expect(allowedMethods({'collections.methods': 'cash'}).length, 5);
  });
}
