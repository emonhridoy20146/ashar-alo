//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_location_result_rejected_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_location_result.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLocationResult {
  /// Returns a new [MfLocationResult] instance.
  MfLocationResult({

    required  this.accepted,

    required  this.rejected,
  });

  @JsonKey(
    
    name: r'accepted',
    required: true,
    includeIfNull: false,
  )


  final int accepted;



  @JsonKey(
    
    name: r'rejected',
    required: true,
    includeIfNull: false,
  )


  final List<MfLocationResultRejectedInner> rejected;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLocationResult &&
      other.accepted == accepted &&
      other.rejected == rejected;

    @override
    int get hashCode =>
        accepted.hashCode +
        rejected.hashCode;

  factory MfLocationResult.fromJson(Map<String, dynamic> json) => _$MfLocationResultFromJson(json);

  Map<String, dynamic> toJson() => _$MfLocationResultToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

