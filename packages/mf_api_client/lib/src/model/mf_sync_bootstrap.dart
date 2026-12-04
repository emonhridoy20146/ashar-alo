//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_sync_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_bootstrap.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncBootstrap {
  /// Returns a new [MfSyncBootstrap] instance.
  MfSyncBootstrap({

    required  this.stage,

    required  this.items,

     this.nextCursor,

    required  this.done,

     this.feedSeq,

    required  this.serverTime,
  });

  @JsonKey(
    
    name: r'stage',
    required: true,
    includeIfNull: false,
  )


  final String stage;



  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfSyncItem> items;



  @JsonKey(
    
    name: r'nextCursor',
    required: false,
    includeIfNull: false,
  )


  final String? nextCursor;



  @JsonKey(
    
    name: r'done',
    required: true,
    includeIfNull: false,
  )


  final bool done;



      /// Position of the change feed when the snapshot started (1.67.0); the first pull starts here.
  @JsonKey(
    
    name: r'feedSeq',
    required: false,
    includeIfNull: false,
  )


  final int? feedSeq;



  @JsonKey(
    
    name: r'serverTime',
    required: true,
    includeIfNull: false,
  )


  final DateTime serverTime;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSyncBootstrap &&
      other.stage == stage &&
      other.items == items &&
      other.nextCursor == nextCursor &&
      other.done == done &&
      other.feedSeq == feedSeq &&
      other.serverTime == serverTime;

    @override
    int get hashCode =>
        stage.hashCode +
        items.hashCode +
        (nextCursor == null ? 0 : nextCursor.hashCode) +
        done.hashCode +
        feedSeq.hashCode +
        serverTime.hashCode;

  factory MfSyncBootstrap.fromJson(Map<String, dynamic> json) => _$MfSyncBootstrapFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncBootstrapToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

