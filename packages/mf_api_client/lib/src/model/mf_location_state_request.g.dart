// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_location_state_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLocationStateRequest _$MfLocationStateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLocationStateRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['states']);
  final val = MfLocationStateRequest(
    states: $checkedConvert(
      'states',
      (v) => (v as List<dynamic>)
          .map(
            (e) => (e as Map<String, dynamic>).map(
              (k, e) => MapEntry(k, e as Object),
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfLocationStateRequestToJson(
  MfLocationStateRequest instance,
) => <String, dynamic>{'states': instance.states};
