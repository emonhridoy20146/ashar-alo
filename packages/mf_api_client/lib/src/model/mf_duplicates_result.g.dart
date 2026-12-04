// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_duplicates_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfDuplicatesResult _$MfDuplicatesResultFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfDuplicatesResult', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['nidTaken', 'phoneMatches']);
      final val = MfDuplicatesResult(
        nidTaken: $checkedConvert('nidTaken', (v) => v as bool),
        phoneMatches: $checkedConvert(
          'phoneMatches',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfCustomerListItem.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfDuplicatesResultToJson(MfDuplicatesResult instance) =>
    <String, dynamic>{
      'nidTaken': instance.nidTaken,
      'phoneMatches': instance.phoneMatches.map((e) => e.toJson()).toList(),
    };
