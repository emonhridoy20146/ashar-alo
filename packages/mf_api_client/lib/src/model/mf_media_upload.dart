//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_media_upload.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMediaUpload {
  /// Returns a new [MfMediaUpload] instance.
  MfMediaUpload({

    required  this.mediaId,

    required  this.url,

     this.headers,

    required  this.expiresAt,
  });

  @JsonKey(
    
    name: r'mediaId',
    required: true,
    includeIfNull: false,
  )


  final String mediaId;



  @JsonKey(
    
    name: r'url',
    required: true,
    includeIfNull: false,
  )


  final String url;



  @JsonKey(
    
    name: r'headers',
    required: false,
    includeIfNull: false,
  )


  final Map<String, String>? headers;



  @JsonKey(
    
    name: r'expiresAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime expiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMediaUpload &&
      other.mediaId == mediaId &&
      other.url == url &&
      other.headers == headers &&
      other.expiresAt == expiresAt;

    @override
    int get hashCode =>
        mediaId.hashCode +
        url.hashCode +
        headers.hashCode +
        expiresAt.hashCode;

  factory MfMediaUpload.fromJson(Map<String, dynamic> json) => _$MfMediaUploadFromJson(json);

  Map<String, dynamic> toJson() => _$MfMediaUploadToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

