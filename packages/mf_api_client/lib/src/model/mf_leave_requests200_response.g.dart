// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_leave_requests200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLeaveRequests200Response _$MfLeaveRequests200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLeaveRequests200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfLeaveRequests200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfLeaveRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    counts: $checkedConvert(
      'counts',
      (v) => (v as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfLeaveRequests200ResponseToJson(
  MfLeaveRequests200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'counts': ?instance.counts,
};
