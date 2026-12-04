//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_media_upload_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMediaUploadRequest {
  /// Returns a new [MfMediaUploadRequest] instance.
  MfMediaUploadRequest({

    required  this.kind,

    required  this.contentType,

    required  this.sizeBytes,

    required  this.sha256,

    required  this.capturedAt,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'contentType',
    required: true,
    includeIfNull: false,
  )


  final String contentType;



  @JsonKey(
    
    name: r'sizeBytes',
    required: true,
    includeIfNull: false,
  )


  final int sizeBytes;



  @JsonKey(
    
    name: r'sha256',
    required: true,
    includeIfNull: false,
  )


  final String sha256;



  @JsonKey(
    
    name: r'capturedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime capturedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMediaUploadRequest &&
      other.kind == kind &&
      other.contentType == contentType &&
      other.sizeBytes == sizeBytes &&
      other.sha256 == sha256 &&
      other.capturedAt == capturedAt;

    @override
    int get hashCode =>
        kind.hashCode +
        contentType.hashCode +
        sizeBytes.hashCode +
        sha256.hashCode +
        capturedAt.hashCode;

  factory MfMediaUploadRequest.fromJson(Map<String, dynamic> json) => _$MfMediaUploadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfMediaUploadRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

