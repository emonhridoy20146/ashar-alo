//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_close.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerClose {
  /// Returns a new [MfCustomerClose] instance.
  MfCustomerClose({

    required  this.reason,

    required  this.code,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;



  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerCloseCodeEnum code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerClose &&
      other.reason == reason &&
      other.code == code;

    @override
    int get hashCode =>
        reason.hashCode +
        code.hashCode;

  factory MfCustomerClose.fromJson(Map<String, dynamic> json) => _$MfCustomerCloseFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerCloseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCustomerCloseCodeEnum {
@JsonValue(r'entered_by_mistake')
enteredByMistake(r'entered_by_mistake'),
@JsonValue(r'left_area')
leftArea(r'left_area'),
@JsonValue(r'deceased')
deceased(r'deceased'),
@JsonValue(r'other')
other(r'other');

const MfCustomerCloseCodeEnum(this.value);

final String value;

@override
String toString() => value;
}


