//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_decision.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfDecision {
  /// Returns a new [MfDecision] instance.
  MfDecision({

    required  this.decision,

     this.reason,
  });

  @JsonKey(
    
    name: r'decision',
    required: true,
    includeIfNull: false,
  )


  final MfDecisionDecisionEnum decision;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfDecision &&
      other.decision == decision &&
      other.reason == reason;

    @override
    int get hashCode =>
        decision.hashCode +
        reason.hashCode;

  factory MfDecision.fromJson(Map<String, dynamic> json) => _$MfDecisionFromJson(json);

  Map<String, dynamic> toJson() => _$MfDecisionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfDecisionDecisionEnum {
@JsonValue(r'approve')
approve(r'approve'),
@JsonValue(r'reject')
reject(r'reject');

const MfDecisionDecisionEnum(this.value);

final String value;

@override
String toString() => value;
}


