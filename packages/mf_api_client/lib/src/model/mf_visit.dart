//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:mf_api_client/src/model/mf_branch_ref.dart';
import 'package:mf_api_client/src/model/mf_customer_all_of_photo.dart';
import 'package:mf_api_client/src/model/mf_member_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_visit.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfVisit {
  /// Returns a new [MfVisit] instance.
  MfVisit({

    required  this.id,

    required  this.clientId,

    required  this.customerId,

    required  this.user,

     this.customer,

     this.branch,

    required  this.checkInAt,

     this.checkOutAt,

    required  this.outcome,

     this.note,

    required  this.geo,

     this.distanceToPinM,

     this.flags,

     this.photos,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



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
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final MfUserRef user;



  @JsonKey(
    
    name: r'customer',
    required: false,
    includeIfNull: false,
  )


  final MfMemberRef? customer;



  @JsonKey(
    
    name: r'branch',
    required: false,
    includeIfNull: false,
  )


  final MfBranchRef? branch;



  @JsonKey(
    
    name: r'checkInAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime checkInAt;



  @JsonKey(
    
    name: r'checkOutAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? checkOutAt;



  @JsonKey(
    
    name: r'outcome',
    required: true,
    includeIfNull: false,
  )


  final String outcome;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'geo',
    required: true,
    includeIfNull: false,
  )


  final MfGeoFix geo;



  @JsonKey(
    
    name: r'distanceToPinM',
    required: false,
    includeIfNull: false,
  )


  final num? distanceToPinM;



  @JsonKey(
    
    name: r'flags',
    required: false,
    includeIfNull: false,
  )


  final List<String>? flags;



  @JsonKey(
    
    name: r'photos',
    required: false,
    includeIfNull: false,
  )


  final List<MfCustomerAllOfPhoto>? photos;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfVisit &&
      other.id == id &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.user == user &&
      other.customer == customer &&
      other.branch == branch &&
      other.checkInAt == checkInAt &&
      other.checkOutAt == checkOutAt &&
      other.outcome == outcome &&
      other.note == note &&
      other.geo == geo &&
      other.distanceToPinM == distanceToPinM &&
      other.flags == flags &&
      other.photos == photos;

    @override
    int get hashCode =>
        id.hashCode +
        clientId.hashCode +
        customerId.hashCode +
        user.hashCode +
        customer.hashCode +
        branch.hashCode +
        checkInAt.hashCode +
        checkOutAt.hashCode +
        outcome.hashCode +
        note.hashCode +
        geo.hashCode +
        distanceToPinM.hashCode +
        flags.hashCode +
        photos.hashCode;

  factory MfVisit.fromJson(Map<String, dynamic> json) => _$MfVisitFromJson(json);

  Map<String, dynamic> toJson() => _$MfVisitToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

