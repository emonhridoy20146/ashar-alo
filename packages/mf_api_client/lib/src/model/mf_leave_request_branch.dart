//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_leave_request_branch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLeaveRequestBranch {
  /// Returns a new [MfLeaveRequestBranch] instance.
  MfLeaveRequestBranch({

     this.id,

     this.code,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLeaveRequestBranch &&
      other.id == id &&
      other.code == code;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode;

  factory MfLeaveRequestBranch.fromJson(Map<String, dynamic> json) => _$MfLeaveRequestBranchFromJson(json);

  Map<String, dynamic> toJson() => _$MfLeaveRequestBranchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

