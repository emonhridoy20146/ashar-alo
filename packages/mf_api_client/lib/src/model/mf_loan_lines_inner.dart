//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_loan_lines_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoanLinesInner {
  /// Returns a new [MfLoanLinesInner] instance.
  MfLoanLinesInner({

    required  this.seq,

    required  this.dueDate,

    required  this.amountPoisha,

    required  this.paidPoisha,

    required  this.status,
  });

  @JsonKey(
    
    name: r'seq',
    required: true,
    includeIfNull: false,
  )


  final int seq;



  @JsonKey(
    
    name: r'dueDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime dueDate;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'amountPoisha',
    required: true,
    includeIfNull: false,
  )


  final int amountPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'paidPoisha',
    required: true,
    includeIfNull: false,
  )


  final int paidPoisha;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfLoanLinesInnerStatusEnum status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoanLinesInner &&
      other.seq == seq &&
      other.dueDate == dueDate &&
      other.amountPoisha == amountPoisha &&
      other.paidPoisha == paidPoisha &&
      other.status == status;

    @override
    int get hashCode =>
        seq.hashCode +
        dueDate.hashCode +
        amountPoisha.hashCode +
        paidPoisha.hashCode +
        status.hashCode;

  factory MfLoanLinesInner.fromJson(Map<String, dynamic> json) => _$MfLoanLinesInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoanLinesInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfLoanLinesInnerStatusEnum {
@JsonValue(r'paid')
paid(r'paid'),
@JsonValue(r'partial')
partial(r'partial'),
@JsonValue(r'due')
due(r'due'),
@JsonValue(r'overdue')
overdue(r'overdue'),
@JsonValue(r'upcoming')
upcoming(r'upcoming');

const MfLoanLinesInnerStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


