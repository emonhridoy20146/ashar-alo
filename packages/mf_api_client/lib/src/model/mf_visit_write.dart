//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_visit_write.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfVisitWrite {
  /// Returns a new [MfVisitWrite] instance.
  MfVisitWrite({

    required  this.clientId,

    required  this.customerId,

     this.checkInAt,

     this.checkOutAt,

     this.outcome,

     this.note,

     this.geo,
  });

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
    
    name: r'checkInAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? checkInAt;



  @JsonKey(
    
    name: r'checkOutAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? checkOutAt;



  @JsonKey(
    
    name: r'outcome',
    required: false,
    includeIfNull: false,
  )


  final String? outcome;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'geo',
    required: false,
    includeIfNull: false,
  )


  final MfGeoFix? geo;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfVisitWrite &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.checkInAt == checkInAt &&
      other.checkOutAt == checkOutAt &&
      other.outcome == outcome &&
      other.note == note &&
      other.geo == geo;

    @override
    int get hashCode =>
        clientId.hashCode +
        customerId.hashCode +
        checkInAt.hashCode +
        checkOutAt.hashCode +
        outcome.hashCode +
        note.hashCode +
        geo.hashCode;

  factory MfVisitWrite.fromJson(Map<String, dynamic> json) => _$MfVisitWriteFromJson(json);

  Map<String, dynamic> toJson() => _$MfVisitWriteToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

