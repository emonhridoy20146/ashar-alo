// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_export_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfExportRequest _$MfExportRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfExportRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['kind']);
      final val = MfExportRequest(
        kind: $checkedConvert('kind', (v) => v as String),
        params: $checkedConvert(
          'params',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfExportRequestToJson(MfExportRequest instance) =>
    <String, dynamic>{'kind': instance.kind, 'params': ?instance.params};
