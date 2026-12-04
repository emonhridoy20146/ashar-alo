//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_all_of_photo.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerAllOfPhoto {
  /// Returns a new [MfCustomerAllOfPhoto] instance.
  MfCustomerAllOfPhoto({

    required  this.mediaId,
  });

  @JsonKey(
    
    name: r'mediaId',
    required: true,
    includeIfNull: false,
  )


  final String mediaId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerAllOfPhoto &&
      other.mediaId == mediaId;

    @override
    int get hashCode =>
        mediaId.hashCode;

  factory MfCustomerAllOfPhoto.fromJson(Map<String, dynamic> json) => _$MfCustomerAllOfPhotoFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerAllOfPhotoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

