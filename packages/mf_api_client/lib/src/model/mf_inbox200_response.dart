//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_inbox_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_inbox200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfInbox200Response {
  /// Returns a new [MfInbox200Response] instance.
  MfInbox200Response({

    required  this.items,

     this.nextCursor,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfInboxItem> items;



  @JsonKey(
    
    name: r'nextCursor',
    required: false,
    includeIfNull: false,
  )


  final String? nextCursor;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfInbox200Response &&
      other.items == items &&
      other.nextCursor == nextCursor;

    @override
    int get hashCode =>
        items.hashCode +
        (nextCursor == null ? 0 : nextCursor.hashCode);

  factory MfInbox200Response.fromJson(Map<String, dynamic> json) => _$MfInbox200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfInbox200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

