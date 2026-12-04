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
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfPinProposal> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPinProposals200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfPinProposals200Response.fromJson(Map<String, dynamic> json) => _$MfPinProposals200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfPinProposals200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

