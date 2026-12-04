//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_sync_push_response_results_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sync_push_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSyncPushResponse {
  /// Returns a new [MfSyncPushResponse] instance.
  MfSyncPushResponse({

    required  this.results,

    required  this.serverTime,
  });

  @JsonKey(
    
    name: r'results',
    required: true,
    includeIfNull: false,
  )


  final List<MfSyncPushResponseResultsInner> results;



  @JsonKey(
    
    name: r'serverTime',
    required: true,
    includeIfNull: false,
  )


  final DateTime serverTime;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSyncPushResponse &&
      other.results == results &&
      other.serverTime == serverTime;

    @override
    int get hashCode =>
        results.hashCode +
        serverTime.hashCode;

  factory MfSyncPushResponse.fromJson(Map<String, dynamic> json) => _$MfSyncPushResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfSyncPushResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

