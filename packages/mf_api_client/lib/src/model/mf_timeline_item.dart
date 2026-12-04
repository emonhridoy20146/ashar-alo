//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_timeline_item.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfTimelineItem {
  /// Returns a new [MfTimelineItem] instance.
  MfTimelineItem({

    required  this.kind,

    required  this.at,

     this.by,

    required  this.summary,

     this.ref,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final MfTimelineItemKindEnum kind;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;



  @JsonKey(
    
    name: r'by',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? by;



  @JsonKey(
    
    name: r'summary',
    required: true,
    includeIfNull: false,
  )


  final String summary;



  @JsonKey(
    
    name: r'ref',
    required: false,
    includeIfNull: false,
  )


  final String? ref;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfTimelineItem &&
      other.kind == kind &&
      other.at == at &&
      other.by == by &&
      other.summary == summary &&
      other.ref == ref;

    @override
    int get hashCode =>
        kind.hashCode +
        at.hashCode +
        by.hashCode +
        summary.hashCode +
        ref.hashCode;

  factory MfTimelineItem.fromJson(Map<String, dynamic> json) => _$MfTimelineItemFromJson(json);

  Map<String, dynamic> toJson() => _$MfTimelineItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfTimelineItemKindEnum {
@JsonValue(r'collection')
collection(r'collection'),
@JsonValue(r'visit')
visit(r'visit'),
@JsonValue(r'note')
note(r'note'),
@JsonValue(r'promise')
promise(r'promise'),
@JsonValue(r'pin')
pin(r'pin'),
@JsonValue(r'loan_event')
loanEvent(r'loan_event'),
@JsonValue(r'adjustment')
adjustment(r'adjustment'),
@JsonValue(r'edit')
edit(r'edit'),
@JsonValue(r'contact')
contact(r'contact');

const MfTimelineItemKindEnum(this.value);

final String value;

@override
String toString() => value;
}


