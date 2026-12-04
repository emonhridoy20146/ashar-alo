//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_push_response_results_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncPushResponseResultsInner {
  /// Returns a new [MfSyncPushResponseResultsInner] instance.
  MfSyncPushResponseResultsInner({

    required  this.mutationId,

    required  this.status,

     this.entityId,

     this.code,

     this.message,

     this.data,
  });

  @JsonKey(
    
    name: r'mutationId',
    required: true,
    includeIfNull: false,
  )


  final String mutationId;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfSyncPushResponseResultsInnerStatusEnum status;



  @JsonKey(
    
    name: r'entityId',
    required: false,
    includeIfNull: false,
  )


  final String? entityId;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;



  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSyncPushResponseResultsInner &&
      other.mutationId == mutationId &&
      other.status == status &&
      other.entityId == entityId &&
      other.code == code &&
      other.message == message &&
      other.data == data;

    @override
    int get hashCode =>
        mutationId.hashCode +
        status.hashCode +
        entityId.hashCode +
        code.hashCode +
        message.hashCode +
        data.hashCode;

  factory MfSyncPushResponseResultsInner.fromJson(Map<String, dynamic> json) => _$MfSyncPushResponseResultsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncPushResponseResultsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfSyncPushResponseResultsInnerStatusEnum {
@JsonValue(r'applied')
applied(r'applied'),
@JsonValue(r'replayed')
replayed(r'replayed'),
@JsonValue(r'conflict')
conflict(r'conflict'),
@JsonValue(r'rejected')
rejected(r'rejected');

const MfSyncPushResponseResultsInnerStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


