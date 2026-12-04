//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_login_request_device.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoginRequestDevice {
  /// Returns a new [MfLoginRequestDevice] instance.
  MfLoginRequestDevice({

     this.model,

     this.os,

     this.appVersion,
  });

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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoginRequestDevice &&
      other.model == model &&
      other.os == os &&
      other.appVersion == appVersion;

    @override
    int get hashCode =>
        model.hashCode +
        os.hashCode +
        appVersion.hashCode;

  factory MfLoginRequestDevice.fromJson(Map<String, dynamic> json) => _$MfLoginRequestDeviceFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoginRequestDeviceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

