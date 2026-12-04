//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_collection_page_totals.dart';
import 'package:mf_api_client/src/model/mf_collection.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_page.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionPage {
  /// Returns a new [MfCollectionPage] instance.
  MfCollectionPage({

    required  this.items,

     this.nextCursor,

     this.totals,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfCollection> items;



  @JsonKey(
    
    name: r'nextCursor',
    required: false,
    includeIfNull: false,
  )


  final String? nextCursor;



  @JsonKey(
    
    name: r'totals',
    required: false,
    includeIfNull: false,
  )


  final MfCollectionPageTotals? totals;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionPage &&
      other.items == items &&
      other.nextCursor == nextCursor &&
      other.totals == totals;

    @override
    int get hashCode =>
        items.hashCode +
        (nextCursor == null ? 0 : nextCursor.hashCode) +
        totals.hashCode;

  factory MfCollectionPage.fromJson(Map<String, dynamic> json) => _$MfCollectionPageFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionPageToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

