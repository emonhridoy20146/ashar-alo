//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_export_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfExportRequest {
  /// Returns a new [MfExportRequest] instance.
  MfExportRequest({

    required  this.kind,

     this.params,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'params',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? params;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfExportRequest &&
      other.kind == kind &&
      other.params == params;

    @override
    int get hashCode =>
        kind.hashCode +
        params.hashCode;

  factory MfExportRequest.fromJson(Map<String, dynamic> json) => _$MfExportRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfExportRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

