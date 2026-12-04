//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_note_write.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNoteWrite {
  /// Returns a new [MfNoteWrite] instance.
  MfNoteWrite({

    required  this.clientId,

    required  this.category,

    required  this.text,
  });

  @JsonKey(
    
    name: r'clientId',
    required: true,
    includeIfNull: false,
  )


  final String clientId;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNoteWrite &&
      other.clientId == clientId &&
      other.category == category &&
      other.text == text;

    @override
    int get hashCode =>
        clientId.hashCode +
        category.hashCode +
        text.hashCode;

  factory MfNoteWrite.fromJson(Map<String, dynamic> json) => _$MfNoteWriteFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoteWriteToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

