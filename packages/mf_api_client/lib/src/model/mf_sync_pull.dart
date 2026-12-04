//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_me.dart';
import 'package:mf_api_client/src/model/mf_sync_pull_changes_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_pull.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncPull {
  /// Returns a new [MfSyncPull] instance.
  MfSyncPull({

    required  this.changes,

     this.nextCursor,

    required  this.hasMore,

    required  this.serverTime,

    required  this.me,

     this.settings,

     this.flags,
  });

  @JsonKey(
    
    name: r'changes',
    required: true,
    includeIfNull: false,
  )


  final List<MfSyncPullChangesInner> changes;



  @JsonKey(
    
    name: r'nextCursor',
    required: false,
    includeIfNull: false,
  )


  final String? nextCursor;



  @JsonKey(
    
    name: r'hasMore',
    required: true,
    includeIfNull: false,
  )


  final bool hasMore;



  @JsonKey(
    
    name: r'serverTime',
    required: true,
    includeIfNull: false,
  )


  final DateTime serverTime;



  @JsonKey(
    
    name: r'me',
    required: true,
    includeIfNull: false,
  )


  final MfMe me;



  @JsonKey(
    
    name: r'settings',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? settings;



  @JsonKey(
    
    name: r'flags',
    required: false,
    includeIfNull: false,
  )


  final Map<String, bool>? flags;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSyncPull &&
      other.changes == changes &&
      other.nextCursor == nextCursor &&
      other.hasMore == hasMore &&
      other.serverTime == serverTime &&
      other.me == me &&
      other.settings == settings &&
      other.flags == flags;

    @override
    int get hashCode =>
        changes.hashCode +
        nextCursor.hashCode +
        hasMore.hashCode +
        serverTime.hashCode +
        me.hashCode +
        settings.hashCode +
        flags.hashCode;

  factory MfSyncPull.fromJson(Map<String, dynamic> json) => _$MfSyncPullFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncPullToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

