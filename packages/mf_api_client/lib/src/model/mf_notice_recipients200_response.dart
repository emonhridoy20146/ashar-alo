//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_notice_recipients200_response_items_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_notice_recipients200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNoticeRecipients200Response {
  /// Returns a new [MfNoticeRecipients200Response] instance.
  MfNoticeRecipients200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfNoticeRecipients200ResponseItemsInner> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNoticeRecipients200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfNoticeRecipients200Response.fromJson(Map<String, dynamic> json) => _$MfNoticeRecipients200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeRecipients200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

