//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_media_purge.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMediaPurge {
  /// Returns a new [MfMediaPurge] instance.
  MfMediaPurge({

    required  this.month,

    required  this.confirm,
  });

  @JsonKey(
    
    name: r'month',
    required: true,
    includeIfNull: false,
  )


  final String month;



      /// \"DELETE YYYY-MM\"
  @JsonKey(
    
    name: r'confirm',
    required: true,
    includeIfNull: false,
  )


  final String confirm;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMediaPurge &&
      other.month == month &&
      other.confirm == confirm;

    @override
    int get hashCode =>
        month.hashCode +
        confirm.hashCode;

  factory MfMediaPurge.fromJson(Map<String, dynamic> json) => _$MfMediaPurgeFromJson(json);

  Map<String, dynamic> toJson() => _$MfMediaPurgeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

