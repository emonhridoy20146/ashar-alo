//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_receipt_block_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfReceiptBlockRequest {
  /// Returns a new [MfReceiptBlockRequest] instance.
  MfReceiptBlockRequest({

    required  this.deviceId,

    required  this.businessDate,

     this.size = 100,
  });

  @JsonKey(
    
    name: r'deviceId',
    required: true,
    includeIfNull: false,
  )


  final String deviceId;



  @JsonKey(
    
    name: r'businessDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime businessDate;



  @JsonKey(
    defaultValue: 100,
    name: r'size',
    required: false,
    includeIfNull: false,
  )


  final int? size;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfReceiptBlockRequest &&
      other.deviceId == deviceId &&
      other.businessDate == businessDate &&
      other.size == size;

    @override
    int get hashCode =>
        deviceId.hashCode +
        businessDate.hashCode +
        size.hashCode;

  factory MfReceiptBlockRequest.fromJson(Map<String, dynamic> json) => _$MfReceiptBlockRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfReceiptBlockRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

