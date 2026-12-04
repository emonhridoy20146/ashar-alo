//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_phone.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPhone {
  /// Returns a new [MfPhone] instance.
  MfPhone({

    required  this.number,

    required  this.label,

    required  this.of_,

     this.addedBy,

     this.addedAt,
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


  final MfPhoneLabelEnum label;



  @JsonKey(
    
    name: r'of',
    required: true,
    includeIfNull: false,
  )


  final MfPhoneOf_Enum of_;



  @JsonKey(
    
    name: r'addedBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? addedBy;



  @JsonKey(
    
    name: r'addedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? addedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPhone &&
      other.number == number &&
      other.label == label &&
      other.of_ == of_ &&
      other.addedBy == addedBy &&
      other.addedAt == addedAt;

    @override
    int get hashCode =>
        number.hashCode +
        label.hashCode +
        of_.hashCode +
        addedBy.hashCode +
        addedAt.hashCode;

  factory MfPhone.fromJson(Map<String, dynamic> json) => _$MfPhoneFromJson(json);

  Map<String, dynamic> toJson() => _$MfPhoneToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPhoneLabelEnum {
@JsonValue(r'self')
self(r'self'),
@JsonValue(r'spouse')
spouse(r'spouse'),
@JsonValue(r'child')
child(r'child'),
@JsonValue(r'parent')
parent(r'parent'),
@JsonValue(r'shop')
shop(r'shop'),
@JsonValue(r'other')
other(r'other');

const MfPhoneLabelEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MfPhoneOf_Enum {
@JsonValue(r'customer')
customer(r'customer'),
@JsonValue(r'guarantor')
guarantor(r'guarantor');

const MfPhoneOf_Enum(this.value);

final String value;

@override
String toString() => value;
}


