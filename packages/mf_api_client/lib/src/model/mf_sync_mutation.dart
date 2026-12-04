//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_sync_mutation_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_mutation.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncMutation {
  /// Returns a new [MfSyncMutation] instance.
  MfSyncMutation({

    required  this.mutationId,

    required  this.entity,

    required  this.op,

    required  this.payload,

    required  this.clientTime,
  });

      /// UUIDv7; equals the entity clientId and the idempotency key
  @JsonKey(
    
    name: r'mutationId',
    required: true,
    includeIfNull: false,
  )


  final String mutationId;



  @JsonKey(
    
    name: r'entity',
    required: true,
    includeIfNull: false,
  )


  final MfSyncMutationEntity entity;



  @JsonKey(
    
    name: r'op',
    required: true,
    includeIfNull: false,
  )


  final String op;



  @JsonKey(
    
    name: r'payload',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object> payload;



  @JsonKey(
    
    name: r'clientTime',
    required: true,
    includeIfNull: false,
  )


  final DateTime clientTime;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSyncMutation &&
      other.mutationId == mutationId &&
      other.entity == entity &&
      other.op == op &&
      other.payload == payload &&
      other.clientTime == clientTime;

    @override
    int get hashCode =>
        mutationId.hashCode +
        entity.hashCode +
        op.hashCode +
        payload.hashCode +
        clientTime.hashCode;

  factory MfSyncMutation.fromJson(Map<String, dynamic> json) => _$MfSyncMutationFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncMutationToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

