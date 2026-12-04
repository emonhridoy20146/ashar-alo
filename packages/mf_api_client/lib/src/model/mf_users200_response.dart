//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_users200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfUsers200Response {
  /// Returns a new [MfUsers200Response] instance.
  MfUsers200Response({

    required  this.items,

     this.nextCursor,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfUser> items;



  @JsonKey(
    
    name: r'nextCursor',
    required: false,
    includeIfNull: false,
  )


  final String? nextCursor;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfUsers200Response &&
      other.items == items &&
      other.nextCursor == nextCursor;

    @override
    int get hashCode =>
        items.hashCode +
        (nextCursor == null ? 0 : nextCursor.hashCode);

  factory MfUsers200Response.fromJson(Map<String, dynamic> json) => _$MfUsers200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfUsers200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

