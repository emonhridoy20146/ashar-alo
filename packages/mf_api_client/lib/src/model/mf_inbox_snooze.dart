//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_inbox_snooze.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfInboxSnooze {
  /// Returns a new [MfInboxSnooze] instance.
  MfInboxSnooze({

    required  this.until,
  });

  @JsonKey(
    
    name: r'until',
    required: true,
    includeIfNull: false,
  )


  final DateTime until;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfInboxSnooze &&
      other.until == until;

    @override
    int get hashCode =>
        until.hashCode;

  factory MfInboxSnooze.fromJson(Map<String, dynamic> json) => _$MfInboxSnoozeFromJson(json);

  Map<String, dynamic> toJson() => _$MfInboxSnoozeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

