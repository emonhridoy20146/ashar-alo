//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_duplicates_check.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfDuplicatesCheck {
  /// Returns a new [MfDuplicatesCheck] instance.
  MfDuplicatesCheck({

     this.nid,

     this.phone,

     this.guarantorPhone,
  });

  @JsonKey(
    
    name: r'nid',
    required: false,
    includeIfNull: false,
  )


  final String? nid;



  @JsonKey(
    
    name: r'phone',
    required: false,
    includeIfNull: false,
  )


  final String? phone;



  @JsonKey(
    
    name: r'guarantorPhone',
    required: false,
    includeIfNull: false,
  )


  final String? guarantorPhone;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfDuplicatesCheck &&
      other.nid == nid &&
      other.phone == phone &&
      other.guarantorPhone == guarantorPhone;

    @override
    int get hashCode =>
        nid.hashCode +
        phone.hashCode +
        guarantorPhone.hashCode;

  factory MfDuplicatesCheck.fromJson(Map<String, dynamic> json) => _$MfDuplicatesCheckFromJson(json);

  Map<String, dynamic> toJson() => _$MfDuplicatesCheckToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

