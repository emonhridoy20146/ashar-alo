// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_pin_proposals_mine200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPinProposalsMine200Response _$MfPinProposalsMine200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfPinProposalsMine200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfPinProposalsMine200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfPinProposal.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfPinProposalsMine200ResponseToJson(
  MfPinProposalsMine200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
