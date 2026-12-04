// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUserRef _$MfUserRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfUserRef', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'name', 'employeeCode']);
      final val = MfUserRef(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        employeeCode: $checkedConvert('employeeCode', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfUserRefToJson(MfUserRef instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name.toJson(),
  'employeeCode': instance.employeeCode,
};
