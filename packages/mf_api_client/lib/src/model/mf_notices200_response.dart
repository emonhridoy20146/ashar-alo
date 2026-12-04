//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_notice.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_notices200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNotices200Response {
  /// Returns a new [MfNotices200Response] instance.
  MfNotices200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfNotice> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNotices200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfNotices200Response.fromJson(Map<String, dynamic> json) => _$MfNotices200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfNotices200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

