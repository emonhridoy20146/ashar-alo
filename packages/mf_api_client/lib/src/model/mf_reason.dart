//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_reason.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfReason {
  /// Returns a new [MfReason] instance.
  MfReason({

     this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfReason &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory MfReason.fromJson(Map<String, dynamic> json) => _$MfReasonFromJson(json);

  Map<String, dynamic> toJson() => _$MfReasonToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

