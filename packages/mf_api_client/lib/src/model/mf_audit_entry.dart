//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_audit_entry.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAuditEntry {
  /// Returns a new [MfAuditEntry] instance.
  MfAuditEntry({

    required  this.id,

    required  this.at,

     this.actor,

    required  this.action,

    required  this.entity,

     this.entityId,

     this.before,

     this.after,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;



  @JsonKey(
    
    name: r'actor',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? actor;



  @JsonKey(
    
    name: r'action',
    required: true,
    includeIfNull: false,
  )


  final String action;



  @JsonKey(
    
    name: r'entity',
    required: true,
    includeIfNull: false,
  )


  final String entity;



  @JsonKey(
    
    name: r'entityId',
    required: false,
    includeIfNull: false,
  )


  final String? entityId;



  @JsonKey(
    
    name: r'before',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? before;



  @JsonKey(
    
    name: r'after',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? after;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAuditEntry &&
      other.id == id &&
      other.at == at &&
      other.actor == actor &&
      other.action == action &&
      other.entity == entity &&
      other.entityId == entityId &&
      other.before == before &&
      other.after == after;

    @override
    int get hashCode =>
        id.hashCode +
        at.hashCode +
        actor.hashCode +
        action.hashCode +
        entity.hashCode +
        entityId.hashCode +
        before.hashCode +
        after.hashCode;

  factory MfAuditEntry.fromJson(Map<String, dynamic> json) => _$MfAuditEntryFromJson(json);

  Map<String, dynamic> toJson() => _$MfAuditEntryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

