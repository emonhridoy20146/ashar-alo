//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_promise_summary.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPromiseSummary {
  /// Returns a new [MfPromiseSummary] instance.
  MfPromiseSummary({

     this.counts,

     this.total,

     this.openToday,

     this.dueThisWeek,

     this.noFollowUp,

     this.keptRatePct,

     this.judgedPromisedPoisha,

     this.judgedCollectedPoisha,
  });

      /// Per status (every status present, 0 when none) for the filters except status.
  @JsonKey(
    
    name: r'counts',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? counts;



  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;



  @JsonKey(
    
    name: r'openToday',
    required: false,
    includeIfNull: false,
  )


  final int? openToday;



  @JsonKey(
    
    name: r'dueThisWeek',
    required: false,
    includeIfNull: false,
  )


  final int? dueThisWeek;



  @JsonKey(
    
    name: r'noFollowUp',
    required: false,
    includeIfNull: false,
  )


  final int? noFollowUp;



  @JsonKey(
    
    name: r'keptRatePct',
    required: false,
    includeIfNull: false,
  )


  final num? keptRatePct;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'judgedPromisedPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? judgedPromisedPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'judgedCollectedPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? judgedCollectedPoisha;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPromiseSummary &&
      other.counts == counts &&
      other.total == total &&
      other.openToday == openToday &&
      other.dueThisWeek == dueThisWeek &&
      other.noFollowUp == noFollowUp &&
      other.keptRatePct == keptRatePct &&
      other.judgedPromisedPoisha == judgedPromisedPoisha &&
      other.judgedCollectedPoisha == judgedCollectedPoisha;

    @override
    int get hashCode =>
        counts.hashCode +
        total.hashCode +
        openToday.hashCode +
        dueThisWeek.hashCode +
        noFollowUp.hashCode +
        (keptRatePct == null ? 0 : keptRatePct.hashCode) +
        judgedPromisedPoisha.hashCode +
        judgedCollectedPoisha.hashCode;

  factory MfPromiseSummary.fromJson(Map<String, dynamic> json) => _$MfPromiseSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$MfPromiseSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

