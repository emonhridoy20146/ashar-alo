//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_notifications_read.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNotificationsRead {
  /// Returns a new [MfNotificationsRead] instance.
  MfNotificationsRead({

     this.ids,

     this.all,
  });

  @JsonKey(
    
    name: r'ids',
    required: false,
    includeIfNull: false,
  )


  final List<String>? ids;



  @JsonKey(
    
    name: r'all',
    required: false,
    includeIfNull: false,
  )


  final bool? all;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNotificationsRead &&
      other.ids == ids &&
      other.all == all;

    @override
    int get hashCode =>
        ids.hashCode +
        all.hashCode;

  factory MfNotificationsRead.fromJson(Map<String, dynamic> json) => _$MfNotificationsReadFromJson(json);

  Map<String, dynamic> toJson() => _$MfNotificationsReadToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

