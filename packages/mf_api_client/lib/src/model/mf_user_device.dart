//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_user_device.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfUserDevice {
  /// Returns a new [MfUserDevice] instance.
  MfUserDevice({

     this.status,

     this.model,

     this.lastSeenAt,
  });

  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final String? status;



  @JsonKey(
    
    name: r'model',
    required: false,
    includeIfNull: false,
  )


  final String? model;



  @JsonKey(
    
    name: r'lastSeenAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastSeenAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfUserDevice &&
      other.status == status &&
      other.model == model &&
      other.lastSeenAt == lastSeenAt;

    @override
    int get hashCode =>
        status.hashCode +
        model.hashCode +
        lastSeenAt.hashCode;

  factory MfUserDevice.fromJson(Map<String, dynamic> json) => _$MfUserDeviceFromJson(json);

  Map<String, dynamic> toJson() => _$MfUserDeviceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

