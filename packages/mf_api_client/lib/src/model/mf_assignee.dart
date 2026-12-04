//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_assignee.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAssignee {
  /// Returns a new [MfAssignee] instance.
  MfAssignee({

    required  this.assigneeId,
  });

  @JsonKey(
    
    name: r'assigneeId',
    required: true,
    includeIfNull: true,
  )


  final String? assigneeId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAssignee &&
      other.assigneeId == assigneeId;

    @override
    int get hashCode =>
        (assigneeId == null ? 0 : assigneeId.hashCode);

  factory MfAssignee.fromJson(Map<String, dynamic> json) => _$MfAssigneeFromJson(json);

  Map<String, dynamic> toJson() => _$MfAssigneeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

