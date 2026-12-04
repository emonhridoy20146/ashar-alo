//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_receipt_block.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfReceiptBlock {
  /// Returns a new [MfReceiptBlock] instance.
  MfReceiptBlock({

    required  this.prefix,

    required  this.fromSeq,

    required  this.toSeq,
  });

  @JsonKey(
    
    name: r'prefix',
    required: true,
    includeIfNull: false,
  )


  final String prefix;



  @JsonKey(
    
    name: r'fromSeq',
    required: true,
    includeIfNull: false,
  )


  final int fromSeq;



  @JsonKey(
    
    name: r'toSeq',
    required: true,
    includeIfNull: false,
  )


  final int toSeq;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfReceiptBlock &&
      other.prefix == prefix &&
      other.fromSeq == fromSeq &&
      other.toSeq == toSeq;

    @override
    int get hashCode =>
        prefix.hashCode +
        fromSeq.hashCode +
        toSeq.hashCode;

  factory MfReceiptBlock.fromJson(Map<String, dynamic> json) => _$MfReceiptBlockFromJson(json);

  Map<String, dynamic> toJson() => _$MfReceiptBlockToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

