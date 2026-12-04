//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_sync_mutation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_push.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncPush {
  /// Returns a new [MfSyncPush] instance.
  MfSyncPush({

     this.deviceState,

    required  this.mutations,
  });

  @JsonKey(
    
    name: r'deviceState',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? deviceState;



  @JsonKey(
    
    name: r'mutations',
    required: true,
    includeIfNull: false,
  )


  final List<MfSyncMutation> mutations;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSyncPush &&
      other.deviceState == deviceState &&
      other.mutations == mutations;

    @override
    int get hashCode =>
        deviceState.hashCode +
        mutations.hashCode;

  factory MfSyncPush.fromJson(Map<String, dynamic> json) => _$MfSyncPushFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncPushToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

