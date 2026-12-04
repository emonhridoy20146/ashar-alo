// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_timeline200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerTimeline200Response _$MfCustomerTimeline200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerTimeline200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfCustomerTimeline200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfTimelineItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerTimeline200ResponseToJson(
  MfCustomerTimeline200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': ?instance.nextCursor,
};
