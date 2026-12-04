// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_resolve.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionResolve _$MfCollectionResolveFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCollectionResolve', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['action', 'note']);
      final val = MfCollectionResolve(
        action: $checkedConvert(
          'action',
          (v) => $enumDecode(_$MfCollectionResolveActionEnumEnumMap, v),
        ),
        loanId: $checkedConvert('loanId', (v) => v as String?),
        proofMediaId: $checkedConvert('proofMediaId', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfCollectionResolveToJson(
  MfCollectionResolve instance,
) => <String, dynamic>{
  'action': _$MfCollectionResolveActionEnumEnumMap[instance.action]!,
  'loanId': ?instance.loanId,
  'proofMediaId': ?instance.proofMediaId,
  'note': instance.note,
};

const _$MfCollectionResolveActionEnumEnumMap = {
  MfCollectionResolveActionEnum.applyToLoan: 'apply_to_loan',
  MfCollectionResolveActionEnum.applyAnyway: 'apply_anyway',
  MfCollectionResolveActionEnum.refund: 'refund',
  MfCollectionResolveActionEnum.void_: 'void',
};
