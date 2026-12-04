//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_sync_item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_item.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncItem {
  /// Returns a new [MfSyncItem] instance.
  MfSyncItem({

    required  this.entity,

    required  this.id,

     this.data,
  });

  @JsonKey(
    
    name: r'entity',
    required: true,
    includeIfNull: false,
  )


  final MfSyncItemEntity entity;



  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSyncItem &&
      other.entity == entity &&
      other.id == id &&
      other.data == data;

    @override
    int get hashCode =>
        entity.hashCode +
        id.hashCode +
        data.hashCode;

  factory MfSyncItem.fromJson(Map<String, dynamic> json) => _$MfSyncItemFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

