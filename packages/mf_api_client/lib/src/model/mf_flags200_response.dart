//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_flag.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_flags200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfFlags200Response {
  /// Returns a new [MfFlags200Response] instance.
  MfFlags200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfFlag> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfFlags200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfFlags200Response.fromJson(Map<String, dynamic> json) => _$MfFlags200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfFlags200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

