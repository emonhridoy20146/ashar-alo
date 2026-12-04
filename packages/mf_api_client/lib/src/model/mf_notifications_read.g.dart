// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notifications_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNotificationsRead _$MfNotificationsReadFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNotificationsRead', json, ($checkedConvert) {
      final val = MfNotificationsRead(
        ids: $checkedConvert(
          'ids',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        all: $checkedConvert('all', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MfNotificationsReadToJson(
  MfNotificationsRead instance,
) => <String, dynamic>{'ids': ?instance.ids, 'all': ?instance.all};
