//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_location_result_rejected_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLocationResultRejectedInner {
  /// Returns a new [MfLocationResultRejectedInner] instance.
  MfLocationResultRejectedInner({

    required  this.index,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'index',
    required: true,
    includeIfNull: false,
  )


  final int index;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLocationResultRejectedInner &&
      other.index == index &&
      other.reason == reason;

    @override
    int get hashCode =>
        index.hashCode +
        reason.hashCode;

  factory MfLocationResultRejectedInner.fromJson(Map<String, dynamic> json) => _$MfLocationResultRejectedInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfLocationResultRejectedInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

