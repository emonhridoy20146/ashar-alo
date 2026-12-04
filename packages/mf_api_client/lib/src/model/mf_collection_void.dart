//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_void.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionVoid {
  /// Returns a new [MfCollectionVoid] instance.
  MfCollectionVoid({

    required  this.by,

    required  this.at,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'by',
    required: true,
    includeIfNull: false,
  )


  final MfUserRef by;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionVoid &&
      other.by == by &&
      other.at == at &&
      other.reason == reason;

    @override
    int get hashCode =>
        by.hashCode +
        at.hashCode +
        reason.hashCode;

  factory MfCollectionVoid.fromJson(Map<String, dynamic> json) => _$MfCollectionVoidFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionVoidToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

