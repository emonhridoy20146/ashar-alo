//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_session.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSession {
  /// Returns a new [MfSession] instance.
  MfSession({

    required  this.id,

    required  this.client,

     this.device,

    required  this.lastUsedAt,

    required  this.current,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'client',
    required: true,
    includeIfNull: false,
  )


  final String client;



  @JsonKey(
    
    name: r'device',
    required: false,
    includeIfNull: false,
  )


  final String? device;



  @JsonKey(
    
    name: r'lastUsedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime lastUsedAt;



  @JsonKey(
    
    name: r'current',
    required: true,
    includeIfNull: false,
  )


  final bool current;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSession &&
      other.id == id &&
      other.client == client &&
      other.device == device &&
      other.lastUsedAt == lastUsedAt &&
      other.current == current;

    @override
    int get hashCode =>
        id.hashCode +
        client.hashCode +
        device.hashCode +
        lastUsedAt.hashCode +
        current.hashCode;

  factory MfSession.fromJson(Map<String, dynamic> json) => _$MfSessionFromJson(json);

  Map<String, dynamic> toJson() => _$MfSessionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

