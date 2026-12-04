//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_resolution.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionResolution {
  /// Returns a new [MfCollectionResolution] instance.
  MfCollectionResolution({

    required  this.action,

    required  this.by,

    required  this.at,

     this.note,
  });

  @JsonKey(
    
    name: r'action',
    required: true,
    includeIfNull: false,
  )


  final String action;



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
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionResolution &&
      other.action == action &&
      other.by == by &&
      other.at == at &&
      other.note == note;

    @override
    int get hashCode =>
        action.hashCode +
        by.hashCode +
        at.hashCode +
        note.hashCode;

  factory MfCollectionResolution.fromJson(Map<String, dynamic> json) => _$MfCollectionResolutionFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionResolutionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

