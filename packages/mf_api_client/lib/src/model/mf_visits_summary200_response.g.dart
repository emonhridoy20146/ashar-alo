// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_visits_summary200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfVisitsSummary200Response _$MfVisitsSummary200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfVisitsSummary200Response', json, ($checkedConvert) {
  final val = MfVisitsSummary200Response(
    total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
    byOutcome: $checkedConvert(
      'byOutcome',
      (v) => (v as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    ),
    staff: $checkedConvert('staff', (v) => (v as num?)?.toInt()),
    members: $checkedConvert('members', (v) => (v as num?)?.toInt()),
    flagged: $checkedConvert('flagged', (v) => (v as num?)?.toInt()),
    farFromPin: $checkedConvert('farFromPin', (v) => (v as num?)?.toInt()),
    noLocation: $checkedConvert('noLocation', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$MfVisitsSummary200ResponseToJson(
  MfVisitsSummary200Response instance,
) => <String, dynamic>{
  'total': ?instance.total,
  'byOutcome': ?instance.byOutcome,
  'staff': ?instance.staff,
  'members': ?instance.members,
  'flagged': ?instance.flagged,
  'farFromPin': ?instance.farFromPin,
  'noLocation': ?instance.noLocation,
};
