// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_visit_write.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfVisitWrite _$MfVisitWriteFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfVisitWrite', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['clientId', 'customerId']);
      final val = MfVisitWrite(
        clientId: $checkedConvert('clientId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String),
        checkInAt: $checkedConvert(
          'checkInAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        checkOutAt: $checkedConvert(
          'checkOutAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        outcome: $checkedConvert('outcome', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
        geo: $checkedConvert(
          'geo',
          (v) =>
              v == null ? null : MfGeoFix.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfVisitWriteToJson(MfVisitWrite instance) =>
    <String, dynamic>{
      'clientId': instance.clientId,
      'customerId': instance.customerId,
      'checkInAt': ?instance.checkInAt?.toIso8601String(),
      'checkOutAt': ?instance.checkOutAt?.toIso8601String(),
      'outcome': ?instance.outcome,
      'note': ?instance.note,
      'geo': ?instance.geo?.toJson(),
    };
