// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_timeline_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfTimelineItem _$MfTimelineItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfTimelineItem', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['kind', 'at', 'summary']);
      final val = MfTimelineItem(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$MfTimelineItemKindEnumEnumMap, v),
        ),
        at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
        by: $checkedConvert(
          'by',
          (v) =>
              v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        summary: $checkedConvert('summary', (v) => v as String),
        ref: $checkedConvert('ref', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfTimelineItemToJson(MfTimelineItem instance) =>
    <String, dynamic>{
      'kind': _$MfTimelineItemKindEnumEnumMap[instance.kind]!,
      'at': instance.at.toIso8601String(),
      'by': ?instance.by?.toJson(),
      'summary': instance.summary,
      'ref': ?instance.ref,
    };

const _$MfTimelineItemKindEnumEnumMap = {
  MfTimelineItemKindEnum.collection: 'collection',
  MfTimelineItemKindEnum.visit: 'visit',
  MfTimelineItemKindEnum.note: 'note',
  MfTimelineItemKindEnum.promise: 'promise',
  MfTimelineItemKindEnum.pin: 'pin',
  MfTimelineItemKindEnum.loanEvent: 'loan_event',
  MfTimelineItemKindEnum.adjustment: 'adjustment',
  MfTimelineItemKindEnum.edit: 'edit',
  MfTimelineItemKindEnum.contact: 'contact',
};
