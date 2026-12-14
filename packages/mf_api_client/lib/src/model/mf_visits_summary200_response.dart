//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_visits_summary200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfVisitsSummary200Response {
  /// Returns a new [MfVisitsSummary200Response] instance.
  MfVisitsSummary200Response({

     this.total,

     this.byOutcome,

     this.staff,

     this.members,

     this.flagged,

     this.farFromPin,

     this.noLocation,
  });

  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;



  @JsonKey(
    
    name: r'byOutcome',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? byOutcome;



  @JsonKey(
    
    name: r'staff',
    required: false,
    includeIfNull: false,
  )


  final int? staff;



  @JsonKey(
    
    name: r'members',
    required: false,
    includeIfNull: false,
  )


  final int? members;



  @JsonKey(
    
    name: r'flagged',
    required: false,
    includeIfNull: false,
  )


  final int? flagged;



  @JsonKey(
    
    name: r'farFromPin',
    required: false,
    includeIfNull: false,
  )


  final int? farFromPin;



  @JsonKey(
    
    name: r'noLocation',
    required: false,
    includeIfNull: false,
  )


  final int? noLocation;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfVisitsSummary200Response &&
      other.total == total &&
      other.byOutcome == byOutcome &&
      other.staff == staff &&
      other.members == members &&
      other.flagged == flagged &&
      other.farFromPin == farFromPin &&
      other.noLocation == noLocation;

    @override
    int get hashCode =>
        total.hashCode +
        byOutcome.hashCode +
        staff.hashCode +
        members.hashCode +
        flagged.hashCode +
        farFromPin.hashCode +
        noLocation.hashCode;

  factory MfVisitsSummary200Response.fromJson(Map<String, dynamic> json) => _$MfVisitsSummary200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfVisitsSummary200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

