// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'i18n_text.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

I18nText _$I18nTextFromJson(Map<String, dynamic> json) =>
    $checkedCreate('I18nText', json, ($checkedConvert) {
      final val = I18nText(
        bn: $checkedConvert('bn', (v) => v as String?),
        en: $checkedConvert('en', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$I18nTextToJson(I18nText instance) => <String, dynamic>{
  'bn': ?instance.bn,
  'en': ?instance.en,
};
