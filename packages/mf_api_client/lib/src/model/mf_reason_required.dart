//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_reason_required.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfReasonRequired {
  /// Returns a new [MfReasonRequired] instance.
  MfReasonRequired({

    required  this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfReasonRequired &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory MfReasonRequired.fromJson(Map<String, dynamic> json) => _$MfReasonRequiredFromJson(json);

  Map<String, dynamic> toJson() => _$MfReasonRequiredToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

