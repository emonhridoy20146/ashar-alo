//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MfCollectionFlag {
      @JsonValue(r'far_from_pin')
      farFromPin(r'far_from_pin'),
      @JsonValue(r'mock_location')
      mockLocation(r'mock_location'),
      @JsonValue(r'no_location')
      noLocation(r'no_location'),
      @JsonValue(r'clock_skew')
      clockSkew(r'clock_skew'),
      @JsonValue(r'late_sync')
      lateSync(r'late_sync'),
      @JsonValue(r'duplicate_txn_ref')
      duplicateTxnRef(r'duplicate_txn_ref'),
      @JsonValue(r'large_amount')
      largeAmount(r'large_amount'),
      @JsonValue(r'same_day_repeat')
      sameDayRepeat(r'same_day_repeat'),
      @JsonValue(r'overpaid')
      overpaid(r'overpaid');

  const MfCollectionFlag(this.value);

  final String value;

  @override
  String toString() => value;
}
