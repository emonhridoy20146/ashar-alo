//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_job.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfJob {
  /// Returns a new [MfJob] instance.
  MfJob({

    required  this.id,

    required  this.status,

     this.url,

     this.rows,

     this.valid,

     this.errors,

     this.duplicates,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfJobStatusEnum status;



  @JsonKey(
    
    name: r'url',
    required: false,
    includeIfNull: false,
  )


  final String? url;



  @JsonKey(
    
    name: r'rows',
    required: false,
    includeIfNull: false,
  )


  final int? rows;



  @JsonKey(
    
    name: r'valid',
    required: false,
    includeIfNull: false,
  )


  final int? valid;



  @JsonKey(
    
    name: r'errors',
    required: false,
    includeIfNull: false,
  )


  final List<Map<String, Object>>? errors;



  @JsonKey(
    
    name: r'duplicates',
    required: false,
    includeIfNull: false,
  )


  final List<Map<String, Object>>? duplicates;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfJob &&
      other.id == id &&
      other.status == status &&
      other.url == url &&
      other.rows == rows &&
      other.valid == valid &&
      other.errors == errors &&
      other.duplicates == duplicates;

    @override
    int get hashCode =>
        id.hashCode +
        status.hashCode +
        url.hashCode +
        rows.hashCode +
        valid.hashCode +
        errors.hashCode +
        duplicates.hashCode;

  factory MfJob.fromJson(Map<String, dynamic> json) => _$MfJobFromJson(json);

  Map<String, dynamic> toJson() => _$MfJobToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfJobStatusEnum {
@JsonValue(r'queued')
queued(r'queued'),
@JsonValue(r'running')
running(r'running'),
@JsonValue(r'done')
done(r'done'),
@JsonValue(r'failed')
failed(r'failed');

const MfJobStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


