//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_pin_proposal.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_pin_proposal_result.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPinProposalResult {
  /// Returns a new [MfPinProposalResult] instance.
  MfPinProposalResult({

    required  this.proposal,

    required  this.applied,

    required  this.direct,
  });

  @JsonKey(
    
    name: r'proposal',
    required: true,
    includeIfNull: false,
  )


  final MfPinProposal proposal;



  @JsonKey(
    
    name: r'applied',
    required: true,
    includeIfNull: false,
  )


  final bool applied;



  @JsonKey(
    
    name: r'direct',
    required: true,
    includeIfNull: false,
  )


  final bool direct;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPinProposalResult &&
      other.proposal == proposal &&
      other.applied == applied &&
      other.direct == direct;

    @override
    int get hashCode =>
        proposal.hashCode +
        applied.hashCode +
        direct.hashCode;

  factory MfPinProposalResult.fromJson(Map<String, dynamic> json) => _$MfPinProposalResultFromJson(json);

  Map<String, dynamic> toJson() => _$MfPinProposalResultToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

