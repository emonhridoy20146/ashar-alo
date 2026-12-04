//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_pin_decision.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPinDecision {
  /// Returns a new [MfPinDecision] instance.
  MfPinDecision({

    required  this.decision,

     this.reason,
  });

  @JsonKey(
    
    name: r'decision',
    required: true,
    includeIfNull: false,
  )


  final MfPinDecisionDecisionEnum decision;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPinDecision &&
      other.decision == decision &&
      other.reason == reason;

    @override
    int get hashCode =>
        decision.hashCode +
        reason.hashCode;

  factory MfPinDecision.fromJson(Map<String, dynamic> json) => _$MfPinDecisionFromJson(json);

  Map<String, dynamic> toJson() => _$MfPinDecisionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPinDecisionDecisionEnum {
@JsonValue(r'approve')
approve(r'approve'),
@JsonValue(r'reject')
reject(r'reject');

const MfPinDecisionDecisionEnum(this.value);

final String value;

@override
String toString() => value;
}


