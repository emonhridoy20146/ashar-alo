//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_transfer.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfTransfer {
  /// Returns a new [MfTransfer] instance.
  MfTransfer({

    required  this.toBranchId,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'toBranchId',
    required: true,
    includeIfNull: false,
  )


  final String toBranchId;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfTransfer &&
      other.toBranchId == toBranchId &&
      other.reason == reason;

    @override
    int get hashCode =>
        toBranchId.hashCode +
        reason.hashCode;

  factory MfTransfer.fromJson(Map<String, dynamic> json) => _$MfTransferFromJson(json);

  Map<String, dynamic> toJson() => _$MfTransferToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

