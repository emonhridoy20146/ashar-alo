//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_notification.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_notifications200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNotifications200Response {
  /// Returns a new [MfNotifications200Response] instance.
  MfNotifications200Response({

    required  this.items,

     this.nextCursor,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfNotification> items;



  @JsonKey(
    
    name: r'nextCursor',
    required: false,
    includeIfNull: false,
  )


  final String? nextCursor;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNotifications200Response &&
      other.items == items &&
      other.nextCursor == nextCursor;

    @override
    int get hashCode =>
        items.hashCode +
        (nextCursor == null ? 0 : nextCursor.hashCode);

  factory MfNotifications200Response.fromJson(Map<String, dynamic> json) => _$MfNotifications200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfNotifications200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

