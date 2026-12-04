//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_phones_write_numbers_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_phones_write.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPhonesWrite {
  /// Returns a new [MfPhonesWrite] instance.
  MfPhonesWrite({

    required  this.numbers,
  });

  @JsonKey(
    
    name: r'numbers',
    required: true,
    includeIfNull: false,
  )


  final List<MfPhonesWriteNumbersInner> numbers;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPhonesWrite &&
      other.numbers == numbers;

    @override
    int get hashCode =>
        numbers.hashCode;

  factory MfPhonesWrite.fromJson(Map<String, dynamic> json) => _$MfPhonesWriteFromJson(json);

  Map<String, dynamic> toJson() => _$MfPhonesWriteToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

