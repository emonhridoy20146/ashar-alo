//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_promise_cancel.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPromiseCancel {
  /// Returns a new [MfPromiseCancel] instance.
  MfPromiseCancel({

     this.reason,

     this.reasonCode,
  });

  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'reasonCode',
    required: false,
    includeIfNull: false,
  )


  final MfPromiseCancelReasonCodeEnum? reasonCode;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPromiseCancel &&
      other.reason == reason &&
      other.reasonCode == reasonCode;

    @override
    int get hashCode =>
        reason.hashCode +
        reasonCode.hashCode;

  factory MfPromiseCancel.fromJson(Map<String, dynamic> json) => _$MfPromiseCancelFromJson(json);

  Map<String, dynamic> toJson() => _$MfPromiseCancelToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPromiseCancelReasonCodeEnum {
@JsonValue(r'customer_asked')
customerAsked(r'customer_asked'),
@JsonValue(r'wrong_amount')
wrongAmount(r'wrong_amount'),
@JsonValue(r'wrong_date')
wrongDate(r'wrong_date'),
@JsonValue(r'member_unreachable')
memberUnreachable(r'member_unreachable'),
@JsonValue(r'entered_by_mistake')
enteredByMistake(r'entered_by_mistake'),
@JsonValue(r'other')
other(r'other');

const MfPromiseCancelReasonCodeEnum(this.value);

final String value;

@override
String toString() => value;
}


