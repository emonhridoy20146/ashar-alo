//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_rbac_override_branch_bulk200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfRbacOverrideBranchBulk200Response {
  /// Returns a new [MfRbacOverrideBranchBulk200Response] instance.
  MfRbacOverrideBranchBulk200Response({

    required  this.applied,
  });

  @JsonKey(
    
    name: r'applied',
    required: true,
    includeIfNull: false,
  )


  final int applied;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfRbacOverrideBranchBulk200Response &&
      other.applied == applied;

    @override
    int get hashCode =>
        applied.hashCode;

  factory MfRbacOverrideBranchBulk200Response.fromJson(Map<String, dynamic> json) => _$MfRbacOverrideBranchBulk200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfRbacOverrideBranchBulk200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

