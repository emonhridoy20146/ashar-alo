//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_report_rows.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfReportRows {
  /// Returns a new [MfReportRows] instance.
  MfReportRows({

    required  this.rows,

     this.totals,
  });

  @JsonKey(
    
    name: r'rows',
    required: true,
    includeIfNull: false,
  )


  final List<Map<String, Object>> rows;



  @JsonKey(
    
    name: r'totals',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? totals;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfReportRows &&
      other.rows == rows &&
      other.totals == totals;

    @override
    int get hashCode =>
        rows.hashCode +
        totals.hashCode;

  factory MfReportRows.fromJson(Map<String, dynamic> json) => _$MfReportRowsFromJson(json);

  Map<String, dynamic> toJson() => _$MfReportRowsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

