//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'i18n_text.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class I18nText {
  /// Returns a new [I18nText] instance.
  I18nText({

     this.bn,

     this.en,
  });

  @JsonKey(
    
    name: r'bn',
    required: false,
    includeIfNull: false,
  )


  final String? bn;



  @JsonKey(
    
    name: r'en',
    required: false,
    includeIfNull: false,
  )


  final String? en;





    @override
    bool operator ==(Object other) => identical(this, other) || other is I18nText &&
      other.bn == bn &&
      other.en == en;

    @override
    int get hashCode =>
        bn.hashCode +
        en.hashCode;

  factory I18nText.fromJson(Map<String, dynamic> json) => _$I18nTextFromJson(json);

  Map<String, dynamic> toJson() => _$I18nTextToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

