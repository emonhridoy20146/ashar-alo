//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_pin_proposal.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_pin_proposals200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPinProposals200Response {
  /// Returns a new [MfPinProposals200Response] instance.
  MfPinProposals200Response({

    required  this.items,

     this.counts,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfPinProposal> items;



      /// Added in 1.73.0: proposals per status (pending, approved, rejected, superseded) for the other filters, for the status chips.
  @JsonKey(
    
    name: r'counts',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? counts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPinProposals200Response &&
      other.items == items &&
      other.counts == counts;

    @override
    int get hashCode =>
        items.hashCode +
        counts.hashCode;

  factory MfPinProposals200Response.fromJson(Map<String, dynamic> json) => _$MfPinProposals200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfPinProposals200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

