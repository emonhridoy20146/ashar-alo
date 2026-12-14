// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_member_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMemberRef _$MfMemberRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfMemberRef', json, ($checkedConvert) {
      final val = MfMemberRef(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
        code: $checkedConvert('code', (v) => v as String?),
        village: $checkedConvert('village', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfMemberRefToJson(MfMemberRef instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'code': ?instance.code,
      'village': ?instance.village,
    };
