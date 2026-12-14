// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_place.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPlace _$MfPlaceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPlace', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['id', 'name', 'icon', 'source', 'location'],
      );
      final val = MfPlace(
        id: $checkedConvert('id', (v) => v as String),
        clientId: $checkedConvert('clientId', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String),
        note: $checkedConvert('note', (v) => v as String?),
        icon: $checkedConvert(
          'icon',
          (v) => $enumDecode(_$MfPlaceIconEnumEnumMap, v),
        ),
        source_: $checkedConvert(
          'source',
          (v) => $enumDecode(_$MfPlaceSource_EnumEnumMap, v),
        ),
        location: $checkedConvert(
          'location',
          (v) => MfPoint.fromJson(v as Map<String, dynamic>),
        ),
        version: $checkedConvert('version', (v) => (v as num?)?.toInt()),
        createdBy: $checkedConvert('createdBy', (v) => v as String?),
        updatedAt: $checkedConvert(
          'updatedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'source_': 'source'});

Map<String, dynamic> _$MfPlaceToJson(MfPlace instance) => <String, dynamic>{
  'id': instance.id,
  'clientId': ?instance.clientId,
  'name': instance.name,
  'note': ?instance.note,
  'icon': _$MfPlaceIconEnumEnumMap[instance.icon]!,
  'source': _$MfPlaceSource_EnumEnumMap[instance.source_]!,
  'location': instance.location.toJson(),
  'version': ?instance.version,
  'createdBy': ?instance.createdBy,
  'updatedAt': ?instance.updatedAt?.toIso8601String(),
};

const _$MfPlaceIconEnumEnumMap = {
  MfPlaceIconEnum.shop: 'shop',
  MfPlaceIconEnum.market: 'market',
  MfPlaceIconEnum.mosque: 'mosque',
  MfPlaceIconEnum.school: 'school',
  MfPlaceIconEnum.bank: 'bank',
  MfPlaceIconEnum.hospital: 'hospital',
  MfPlaceIconEnum.busStop: 'bus_stop',
  MfPlaceIconEnum.office: 'office',
  MfPlaceIconEnum.landmark: 'landmark',
  MfPlaceIconEnum.other: 'other',
};

const _$MfPlaceSource_EnumEnumMap = {
  MfPlaceSource_Enum.mf: 'mf',
  MfPlaceSource_Enum.howlader: 'howlader',
};
