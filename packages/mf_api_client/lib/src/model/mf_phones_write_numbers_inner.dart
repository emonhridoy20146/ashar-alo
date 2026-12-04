//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_phones_write_numbers_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPhonesWriteNumbersInner {
  /// Returns a new [MfPhonesWriteNumbersInner] instance.
  MfPhonesWriteNumbersInner({

    required  this.number,

    required  this.label,

    required  this.of_,
  });

  @JsonKey(
    
    name: r'number',
    required: true,
    includeIfNull: false,
  )


  final String number;



  @JsonKey(
    
    name: r'label',
    required: true,
    includeIfNull: false,
  )


  final String label;



  @JsonKey(
    
    name: r'of',
    required: true,
    includeIfNull: false,
  )


  final String of_;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPhonesWriteNumbersInner &&
      other.number == number &&
      other.label == label &&
      other.of_ == of_;

    @override
    int get hashCode =>
        number.hashCode +
        label.hashCode +
        of_.hashCode;

  factory MfPhonesWriteNumbersInner.fromJson(Map<String, dynamic> json) => _$MfPhonesWriteNumbersInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfPhonesWriteNumbersInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

