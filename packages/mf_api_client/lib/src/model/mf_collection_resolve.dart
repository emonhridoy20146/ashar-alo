//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_resolve.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionResolve {
  /// Returns a new [MfCollectionResolve] instance.
  MfCollectionResolve({

    required  this.action,

     this.loanId,

     this.proofMediaId,

    required  this.note,
  });

  @JsonKey(
    
    name: r'action',
    required: true,
    includeIfNull: false,
  )


  final MfCollectionResolveActionEnum action;



  @JsonKey(
    
    name: r'loanId',
    required: false,
    includeIfNull: false,
  )


  final String? loanId;



  @JsonKey(
    
    name: r'proofMediaId',
    required: false,
    includeIfNull: false,
  )


  final String? proofMediaId;



  @JsonKey(
    
    name: r'note',
    required: true,
    includeIfNull: false,
  )


  final String note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionResolve &&
      other.action == action &&
      other.loanId == loanId &&
      other.proofMediaId == proofMediaId &&
      other.note == note;

    @override
    int get hashCode =>
        action.hashCode +
        loanId.hashCode +
        proofMediaId.hashCode +
        note.hashCode;

  factory MfCollectionResolve.fromJson(Map<String, dynamic> json) => _$MfCollectionResolveFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionResolveToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCollectionResolveActionEnum {
@JsonValue(r'apply_to_loan')
applyToLoan(r'apply_to_loan'),
@JsonValue(r'apply_anyway')
applyAnyway(r'apply_anyway'),
@JsonValue(r'refund')
refund(r'refund'),
@JsonValue(r'void')
void_(r'void');

const MfCollectionResolveActionEnum(this.value);

final String value;

@override
String toString() => value;
}


