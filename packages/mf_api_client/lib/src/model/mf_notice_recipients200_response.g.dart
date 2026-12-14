// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notice_recipients200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNoticeRecipients200Response _$MfNoticeRecipients200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfNoticeRecipients200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfNoticeRecipients200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) => MfNoticeRecipients200ResponseItemsInner.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfNoticeRecipients200ResponseToJson(
  MfNoticeRecipients200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
