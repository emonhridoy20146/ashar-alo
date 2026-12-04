// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_loans200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoans200Response _$MfLoans200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLoans200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfLoans200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfLoanListItem.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfLoans200ResponseToJson(MfLoans200Response instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
    };
