//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_dashboard_overview.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfDashboardOverview {
  /// Returns a new [MfDashboardOverview] instance.
  MfDashboardOverview({

    required  this.collections,

    required  this.portfolio,

     this.dueToday,

     this.promises,

     this.visits,

     this.attendance,

     this.pinsWaiting,

     this.conflicts,

     this.collectionRate,

     this.payStates,

     this.pending,

     this.trackingIssues,

     this.topStaff,
  });

  @JsonKey(
    
    name: r'collections',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object> collections;



  @JsonKey(
    
    name: r'portfolio',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object> portfolio;



  @JsonKey(
    
    name: r'dueToday',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? dueToday;



  @JsonKey(
    
    name: r'promises',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? promises;



  @JsonKey(
    
    name: r'visits',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? visits;



  @JsonKey(
    
    name: r'attendance',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? attendance;



  @JsonKey(
    
    name: r'pinsWaiting',
    required: false,
    includeIfNull: false,
  )


  final int? pinsWaiting;



  @JsonKey(
    
    name: r'conflicts',
    required: false,
    includeIfNull: false,
  )


  final int? conflicts;



  @JsonKey(
    
    name: r'collectionRate',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? collectionRate;



  @JsonKey(
    
    name: r'payStates',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? payStates;



  @JsonKey(
    
    name: r'pending',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? pending;



  @JsonKey(
    
    name: r'trackingIssues',
    required: false,
    includeIfNull: false,
  )


  final int? trackingIssues;



  @JsonKey(
    
    name: r'topStaff',
    required: false,
    includeIfNull: false,
  )


  final List<Map<String, Object>>? topStaff;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfDashboardOverview &&
      other.collections == collections &&
      other.portfolio == portfolio &&
      other.dueToday == dueToday &&
      other.promises == promises &&
      other.visits == visits &&
      other.attendance == attendance &&
      other.pinsWaiting == pinsWaiting &&
      other.conflicts == conflicts &&
      other.collectionRate == collectionRate &&
      other.payStates == payStates &&
      other.pending == pending &&
      other.trackingIssues == trackingIssues &&
      other.topStaff == topStaff;

    @override
    int get hashCode =>
        collections.hashCode +
        portfolio.hashCode +
        dueToday.hashCode +
        promises.hashCode +
        visits.hashCode +
        attendance.hashCode +
        pinsWaiting.hashCode +
        conflicts.hashCode +
        collectionRate.hashCode +
        payStates.hashCode +
        pending.hashCode +
        trackingIssues.hashCode +
        topStaff.hashCode;

  factory MfDashboardOverview.fromJson(Map<String, dynamic> json) => _$MfDashboardOverviewFromJson(json);

  Map<String, dynamic> toJson() => _$MfDashboardOverviewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

