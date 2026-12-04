//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_note.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNote {
  /// Returns a new [MfNote] instance.
  MfNote({

    required  this.id,

    required  this.clientId,

    required  this.customerId,

    required  this.category,

    required  this.text,

     this.createdBy,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'clientId',
    required: true,
    includeIfNull: false,
  )


  final String clientId;



  @JsonKey(
    
    name: r'customerId',
    required: true,
    includeIfNull: false,
  )


  final String customerId;



  @JsonKey(
    
    name: r'category',
    required: true,
    includeIfNull: false,
  )


  final String category;



  @JsonKey(
    
    name: r'text',
    required: true,
    includeIfNull: false,
  )


  final String text;



  @JsonKey(
    
    name: r'createdBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? createdBy;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNote &&
      other.id == id &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.category == category &&
      other.text == text &&
      other.createdBy == createdBy &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        clientId.hashCode +
        customerId.hashCode +
        category.hashCode +
        text.hashCode +
        createdBy.hashCode +
        createdAt.hashCode;

  factory MfNote.fromJson(Map<String, dynamic> json) => _$MfNoteFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoteToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

