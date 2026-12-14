//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_notice_created_by.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNoticeCreatedBy {
  /// Returns a new [MfNoticeCreatedBy] instance.
  MfNoticeCreatedBy({

    required  this.id,

     this.name,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNoticeCreatedBy &&
      other.id == id &&
      other.name == name;

    @override
    int get hashCode =>
        id.hashCode +
        (name == null ? 0 : name.hashCode);

  factory MfNoticeCreatedBy.fromJson(Map<String, dynamic> json) => _$MfNoticeCreatedByFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeCreatedByToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

