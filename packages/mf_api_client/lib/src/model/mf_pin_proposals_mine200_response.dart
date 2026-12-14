//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_pin_proposal.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_pin_proposals_mine200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPinProposalsMine200Response {
  /// Returns a new [MfPinProposalsMine200Response] instance.
  MfPinProposalsMine200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfPinProposal> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPinProposalsMine200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfPinProposalsMine200Response.fromJson(Map<String, dynamic> json) => _$MfPinProposalsMine200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfPinProposalsMine200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

