// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_pin_proposals200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPinProposals200Response _$MfPinProposals200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfPinProposals200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfPinProposals200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfPinProposal.fromJson(e as Map<String, dynamic>))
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

Map<String, dynamic> _$MfPinProposals200ResponseToJson(
  MfPinProposals200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'counts': ?instance.counts,
};
