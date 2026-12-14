//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_promise_resolve.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPromiseResolve {
  /// Returns a new [MfPromiseResolve] instance.
  MfPromiseResolve({

    required  this.note,

     this.reasonCode,
  });

  @JsonKey(
    
    name: r'note',
    required: true,
    includeIfNull: false,
  )


  final String note;



  @JsonKey(
    
    name: r'reasonCode',
    required: false,
    includeIfNull: false,
  )


  final MfPromiseResolveReasonCodeEnum? reasonCode;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPromiseResolve &&
      other.note == note &&
      other.reasonCode == reasonCode;

    @override
    int get hashCode =>
        note.hashCode +
        reasonCode.hashCode;

  factory MfPromiseResolve.fromJson(Map<String, dynamic> json) => _$MfPromiseResolveFromJson(json);

  Map<String, dynamic> toJson() => _$MfPromiseResolveToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPromiseResolveReasonCodeEnum {
@JsonValue(r'paid_outside_app')
paidOutsideApp(r'paid_outside_app'),
@JsonValue(r'rescheduled')
rescheduled(r'rescheduled'),
@JsonValue(r'member_unreachable')
memberUnreachable(r'member_unreachable'),
@JsonValue(r'waived')
waived(r'waived'),
@JsonValue(r'other')
other(r'other');

const MfPromiseResolveReasonCodeEnum(this.value);

final String value;

@override
String toString() => value;
}


