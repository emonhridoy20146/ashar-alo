//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_system_health_jobs_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSystemHealthJobsInner {
  /// Returns a new [MfSystemHealthJobsInner] instance.
  MfSystemHealthJobsInner({

    required  this.name,

     this.lastRunAt,

    required  this.ok,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'lastRunAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastRunAt;



  @JsonKey(
    
    name: r'ok',
    required: true,
    includeIfNull: false,
  )


  final bool ok;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSystemHealthJobsInner &&
      other.name == name &&
      other.lastRunAt == lastRunAt &&
      other.ok == ok;

    @override
    int get hashCode =>
        name.hashCode +
        (lastRunAt == null ? 0 : lastRunAt.hashCode) +
        ok.hashCode;

  factory MfSystemHealthJobsInner.fromJson(Map<String, dynamic> json) => _$MfSystemHealthJobsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfSystemHealthJobsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

