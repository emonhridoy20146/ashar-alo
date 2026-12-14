import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/format/amount_in_words.dart';
import 'package:ashar_alo/core/format/dates.dart' show formatDistance;
import 'package:ashar_alo/core/format/digits.dart';
import 'package:ashar_alo/core/format/money.dart';

void main() {
  group('money', () {
    test('groups the South Asian way', () {
      expect(groupSouthAsian(0), '0');
      expect(groupSouthAsian(999), '999');
      expect(groupSouthAsian(1000), '1,000');
      expect(groupSouthAsian(100000), '1,00,000');
      expect(groupSouthAsian(12345678), '1,23,45,678');
    });

    test('formats poisha with Bangla digits by default', () {
      expect(formatMoney(150000), '৳১,৫০০');
      expect(formatMoney(150050), '৳১,৫০০.৫০');
      expect(formatMoney(612500000, digits: DigitStyle.latin), '৳61,25,000');
      expect(formatMoney(-5000, digits: DigitStyle.latin), '-৳50');
    });

    test('parses keypad input in either digit set to poisha', () {
      expect(parseMoneyInput('1500'), 150000);
      expect(parseMoneyInput('১৫০০'), 150000);
      expect(parseMoneyInput('1,500.5'), 150050);
      expect(parseMoneyInput(''), isNull);
    });
  });

  group('amount in words', () {
    test('Bangla uses lakh / crore', () {
      expect(amountInWordsBn(150000), contains('এক হাজার পাঁচশত'));
      expect(amountInWordsBn(250000000), contains('পঁচিশ লক্ষ'));
    });
    test('English uses lakh / crore', () {
      expect(amountInWordsEn(150000).toLowerCase(), contains('one thousand five hundred'));
      expect(amountInWordsEn(1000000000).toLowerCase(), contains('one crore'));
    });
  });

  test('digits convert both ways', () {
    expect(toBanglaDigits('2026-11-15'), '২০২৬-১১-১৫');
    expect(localizeDigits('42', DigitStyle.latin), '42');
  });

  // FR-MF-327: the route's legs and total.
  test('distance: metres under 1 km, km with one decimal from 1 km, in the language and digits asked', () {
    expect(formatDistance(0, 'bn', DigitStyle.bangla), '০ মি');
    expect(formatDistance(300, 'bn', DigitStyle.bangla), '৩০০ মি');
    expect(formatDistance(999, 'en', DigitStyle.latin), '999 m');
    expect(formatDistance(1000, 'bn', DigitStyle.bangla), '১.০ কিমি');
    expect(formatDistance(2340, 'en', DigitStyle.latin), '2.3 km');
    expect(formatDistance(12360, 'bn', DigitStyle.latin), '12.4 কিমি');
  });
}
