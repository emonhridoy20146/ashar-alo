//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_device.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfDevice {
  /// Returns a new [MfDevice] instance.
  MfDevice({

    required  this.id,

    required  this.userId,

    required  this.status,

     this.model,

     this.os,

     this.appVersion,

     this.lastSeenAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfDeviceStatusEnum status;



  @JsonKey(
    
    name: r'model',
    required: false,
    includeIfNull: false,
  )


  final String? model;



  @JsonKey(
    
    name: r'os',
    required: false,
    includeIfNull: false,
  )


  final String? os;



  @JsonKey(
    
    name: r'appVersion',
    required: false,
    includeIfNull: false,
  )


  final String? appVersion;



  @JsonKey(
    
    name: r'lastSeenAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastSeenAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfDevice &&
      other.id == id &&
      other.userId == userId &&
      other.status == status &&
      other.model == model &&
      other.os == os &&
      other.appVersion == appVersion &&
      other.lastSeenAt == lastSeenAt;

    @override
    int get hashCode =>
        id.hashCode +
        userId.hashCode +
        status.hashCode +
        model.hashCode +
        os.hashCode +
        appVersion.hashCode +
        lastSeenAt.hashCode;

  factory MfDevice.fromJson(Map<String, dynamic> json) => _$MfDeviceFromJson(json);

  Map<String, dynamic> toJson() => _$MfDeviceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfDeviceStatusEnum {
@JsonValue(r'pending')
pending(r'pending'),
@JsonValue(r'approved')
approved(r'approved'),
@JsonValue(r'unbound')
unbound(r'unbound');

const MfDeviceStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


