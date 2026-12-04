// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_location_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLocationResult _$MfLocationResultFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLocationResult', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['accepted', 'rejected']);
      final val = MfLocationResult(
        accepted: $checkedConvert('accepted', (v) => (v as num).toInt()),
        rejected: $checkedConvert(
          'rejected',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfLocationResultRejectedInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfLocationResultToJson(MfLocationResult instance) =>
    <String, dynamic>{
      'accepted': instance.accepted,
      'rejected': instance.rejected.map((e) => e.toJson()).toList(),
    };
