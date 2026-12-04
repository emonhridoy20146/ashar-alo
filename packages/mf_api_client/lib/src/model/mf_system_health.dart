//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_system_health_jobs_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_system_health.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSystemHealth {
  /// Returns a new [MfSystemHealth] instance.
  MfSystemHealth({

    required  this.db,

    required  this.changefeedSeq,

     this.jobs,

     this.counts,
  });

  @JsonKey(
    
    name: r'db',
    required: true,
    includeIfNull: false,
  )


  final String db;



  @JsonKey(
    
    name: r'changefeedSeq',
    required: true,
    includeIfNull: false,
  )


  final int changefeedSeq;



  @JsonKey(
    
    name: r'jobs',
    required: false,
    includeIfNull: false,
  )


  final List<MfSystemHealthJobsInner>? jobs;



  @JsonKey(
    
    name: r'counts',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? counts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSystemHealth &&
      other.db == db &&
      other.changefeedSeq == changefeedSeq &&
      other.jobs == jobs &&
      other.counts == counts;

    @override
    int get hashCode =>
        db.hashCode +
        changefeedSeq.hashCode +
        jobs.hashCode +
        counts.hashCode;

  factory MfSystemHealth.fromJson(Map<String, dynamic> json) => _$MfSystemHealthFromJson(json);

  Map<String, dynamic> toJson() => _$MfSystemHealthToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

