//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_override_bulk_items_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_override_bulk.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfOverrideBulk {
  /// Returns a new [MfOverrideBulk] instance.
  MfOverrideBulk({

    required  this.reason,

    required  this.items,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;



  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfOverrideBulkItemsInner> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfOverrideBulk &&
      other.reason == reason &&
      other.items == items;

    @override
    int get hashCode =>
        reason.hashCode +
        items.hashCode;

  factory MfOverrideBulk.fromJson(Map<String, dynamic> json) => _$MfOverrideBulkFromJson(json);

  Map<String, dynamic> toJson() => _$MfOverrideBulkToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

