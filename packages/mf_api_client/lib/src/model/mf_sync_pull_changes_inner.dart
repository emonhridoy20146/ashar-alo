//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_sync_item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_pull_changes_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncPullChangesInner {
  /// Returns a new [MfSyncPullChangesInner] instance.
  MfSyncPullChangesInner({

    required  this.seq,

    required  this.entity,

    required  this.op,

    required  this.id,

     this.data,
  });

  @JsonKey(
    
    name: r'seq',
    required: true,
    includeIfNull: false,
  )


  final int seq;



  @JsonKey(
    
    name: r'entity',
    required: true,
    includeIfNull: false,
  )


  final MfSyncItemEntity entity;



  @JsonKey(
    
    name: r'op',
    required: true,
    includeIfNull: false,
  )


  final MfSyncPullChangesInnerOpEnum op;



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
    bool operator ==(Object other) => identical(this, other) || other is MfSyncPullChangesInner &&
      other.seq == seq &&
      other.entity == entity &&
      other.op == op &&
      other.id == id &&
      other.data == data;

    @override
    int get hashCode =>
        seq.hashCode +
        entity.hashCode +
        op.hashCode +
        id.hashCode +
        data.hashCode;

  factory MfSyncPullChangesInner.fromJson(Map<String, dynamic> json) => _$MfSyncPullChangesInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncPullChangesInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfSyncPullChangesInnerOpEnum {
@JsonValue(r'upsert')
upsert(r'upsert'),
@JsonValue(r'delete')
delete(r'delete');

const MfSyncPullChangesInnerOpEnum(this.value);

final String value;

@override
String toString() => value;
}


