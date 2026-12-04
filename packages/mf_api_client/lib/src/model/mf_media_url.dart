//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_media_url.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMediaUrl {
  /// Returns a new [MfMediaUrl] instance.
  MfMediaUrl({

    required  this.url,

    required  this.expiresAt,
  });

  @JsonKey(
    
    name: r'url',
    required: true,
    includeIfNull: false,
  )


  final String url;



  @JsonKey(
    
    name: r'expiresAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime expiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMediaUrl &&
      other.url == url &&
      other.expiresAt == expiresAt;

    @override
    int get hashCode =>
        url.hashCode +
        expiresAt.hashCode;

  factory MfMediaUrl.fromJson(Map<String, dynamic> json) => _$MfMediaUrlFromJson(json);

  Map<String, dynamic> toJson() => _$MfMediaUrlToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

