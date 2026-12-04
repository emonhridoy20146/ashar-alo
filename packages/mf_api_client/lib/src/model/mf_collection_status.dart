//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MfCollectionStatus {
      @JsonValue(r'received')
      received(r'received'),
      @JsonValue(r'verified')
      verified(r'verified'),
      @JsonValue(r'voided')
      voided(r'voided'),
      @JsonValue(r'conflict')
      conflict(r'conflict'),
      @JsonValue(r'resolved_applied')
      resolvedApplied(r'resolved_applied'),
      @JsonValue(r'resolved_refunded')
      resolvedRefunded(r'resolved_refunded'),
      @JsonValue(r'resolved_voided')
      resolvedVoided(r'resolved_voided');

  const MfCollectionStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
