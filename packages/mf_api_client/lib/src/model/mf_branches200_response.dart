//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_branch.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_branches200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfBranches200Response {
  /// Returns a new [MfBranches200Response] instance.
  MfBranches200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfBranch> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfBranches200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfBranches200Response.fromJson(Map<String, dynamic> json) => _$MfBranches200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfBranches200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

