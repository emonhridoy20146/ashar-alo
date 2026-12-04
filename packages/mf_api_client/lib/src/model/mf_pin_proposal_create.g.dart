// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_pin_proposal_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPinProposalCreate _$MfPinProposalCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPinProposalCreate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['clientId', 'method', 'lat', 'lng', 'mock'],
      );
      final val = MfPinProposalCreate(
        clientId: $checkedConvert('clientId', (v) => v as String),
        method: $checkedConvert(
          'method',
          (v) => $enumDecode(_$MfPinProposalCreateMethodEnumEnumMap, v),
        ),
        lat: $checkedConvert('lat', (v) => v as num),
        lng: $checkedConvert('lng', (v) => v as num),
        accuracyM: $checkedConvert('accuracyM', (v) => v as num?),
        mock: $checkedConvert('mock', (v) => v as bool),
        deviceGeo: $checkedConvert(
          'deviceGeo',
          (v) =>
              v == null ? null : MfGeoFix.fromJson(v as Map<String, dynamic>),
        ),
        photoMediaId: $checkedConvert('photoMediaId', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfPinProposalCreateToJson(
  MfPinProposalCreate instance,
) => <String, dynamic>{
  'clientId': instance.clientId,
  'method': _$MfPinProposalCreateMethodEnumEnumMap[instance.method]!,
  'lat': instance.lat,
  'lng': instance.lng,
  'accuracyM': ?instance.accuracyM,
  'mock': instance.mock,
  'deviceGeo': ?instance.deviceGeo?.toJson(),
  'photoMediaId': ?instance.photoMediaId,
  'note': ?instance.note,
};

const _$MfPinProposalCreateMethodEnumEnumMap = {
  MfPinProposalCreateMethodEnum.gps: 'gps',
  MfPinProposalCreateMethodEnum.map: 'map',
};
