//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_collection.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_conflicts200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionConflicts200Response {
  /// Returns a new [MfCollectionConflicts200Response] instance.
  MfCollectionConflicts200Response({

    required  this.items,

     this.nextCursor,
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionConflicts200Response &&
      other.items == items &&
      other.nextCursor == nextCursor;

    @override
    int get hashCode =>
        items.hashCode +
        (nextCursor == null ? 0 : nextCursor.hashCode);

  factory MfCollectionConflicts200Response.fromJson(Map<String, dynamic> json) => _$MfCollectionConflicts200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionConflicts200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

