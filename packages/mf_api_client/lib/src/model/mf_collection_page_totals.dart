//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_page_totals.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionPageTotals {
  /// Returns a new [MfCollectionPageTotals] instance.
  MfCollectionPageTotals({

     this.countedPoisha,

     this.byMethod,

     this.byCollector,
  });

      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'countedPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? countedPoisha;



  @JsonKey(
    
    name: r'byMethod',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? byMethod;



  @JsonKey(
    
    name: r'byCollector',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? byCollector;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionPageTotals &&
      other.countedPoisha == countedPoisha &&
      other.byMethod == byMethod &&
      other.byCollector == byCollector;

    @override
    int get hashCode =>
        countedPoisha.hashCode +
        byMethod.hashCode +
        byCollector.hashCode;

  factory MfCollectionPageTotals.fromJson(Map<String, dynamic> json) => _$MfCollectionPageTotalsFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionPageTotalsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

