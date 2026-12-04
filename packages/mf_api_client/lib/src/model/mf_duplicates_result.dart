//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_customer_list_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_duplicates_result.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfDuplicatesResult {
  /// Returns a new [MfDuplicatesResult] instance.
  MfDuplicatesResult({

    required  this.nidTaken,

    required  this.phoneMatches,
  });

  @JsonKey(
    
    name: r'nidTaken',
    required: true,
    includeIfNull: false,
  )


  final bool nidTaken;



  @JsonKey(
    
    name: r'phoneMatches',
    required: true,
    includeIfNull: false,
  )


  final List<MfCustomerListItem> phoneMatches;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfDuplicatesResult &&
      other.nidTaken == nidTaken &&
      other.phoneMatches == phoneMatches;

    @override
    int get hashCode =>
        nidTaken.hashCode +
        phoneMatches.hashCode;

  factory MfDuplicatesResult.fromJson(Map<String, dynamic> json) => _$MfDuplicatesResultFromJson(json);

  Map<String, dynamic> toJson() => _$MfDuplicatesResultToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

