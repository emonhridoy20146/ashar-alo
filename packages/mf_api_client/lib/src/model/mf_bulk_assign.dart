//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_bulk_assign.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfBulkAssign {
  /// Returns a new [MfBulkAssign] instance.
  MfBulkAssign({

    required  this.customerIds,

    required  this.assigneeId,
  });

  @JsonKey(
    
    name: r'customerIds',
    required: true,
    includeIfNull: false,
  )


  final List<String> customerIds;



  @JsonKey(
    
    name: r'assigneeId',
    required: true,
    includeIfNull: true,
  )


  final String? assigneeId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfBulkAssign &&
      other.customerIds == customerIds &&
      other.assigneeId == assigneeId;

    @override
    int get hashCode =>
        customerIds.hashCode +
        (assigneeId == null ? 0 : assigneeId.hashCode);

  factory MfBulkAssign.fromJson(Map<String, dynamic> json) => _$MfBulkAssignFromJson(json);

  Map<String, dynamic> toJson() => _$MfBulkAssignToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

