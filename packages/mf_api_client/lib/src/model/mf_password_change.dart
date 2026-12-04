//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_password_change.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPasswordChange {
  /// Returns a new [MfPasswordChange] instance.
  MfPasswordChange({

    required  this.current,

    required  this.next,
  });

  @JsonKey(
    
    name: r'current',
    required: true,
    includeIfNull: false,
  )


  final String current;



  @JsonKey(
    
    name: r'next',
    required: true,
    includeIfNull: false,
  )


  final String next;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPasswordChange &&
      other.current == current &&
      other.next == next;

    @override
    int get hashCode =>
        current.hashCode +
        next.hashCode;

  factory MfPasswordChange.fromJson(Map<String, dynamic> json) => _$MfPasswordChangeFromJson(json);

  Map<String, dynamic> toJson() => _$MfPasswordChangeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

