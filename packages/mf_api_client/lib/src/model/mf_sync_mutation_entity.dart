//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MfSyncMutationEntity {
      @JsonValue(r'collection')
      collection(r'collection'),
      @JsonValue(r'visit')
      visit(r'visit'),
      @JsonValue(r'visit_checkout')
      visitCheckout(r'visit_checkout'),
      @JsonValue(r'note')
      note(r'note'),
      @JsonValue(r'promise')
      promise(r'promise'),
      @JsonValue(r'promise_cancel')
      promiseCancel(r'promise_cancel'),
      @JsonValue(r'pin_proposal')
      pinProposal(r'pin_proposal'),
      @JsonValue(r'customer_phone')
      customerPhone(r'customer_phone'),
      @JsonValue(r'contact_attempt')
      contactAttempt(r'contact_attempt'),
      @JsonValue(r'attendance_event')
      attendanceEvent(r'attendance_event'),
      @JsonValue(r'attendance_selfie')
      attendanceSelfie(r'attendance_selfie'),
      @JsonValue(r'media_link')
      mediaLink(r'media_link'),
      @JsonValue(r'notice_ack')
      noticeAck(r'notice_ack'),
      @JsonValue(r'leave_request')
      leaveRequest(r'leave_request'),
      @JsonValue(r'place')
      place(r'place'),
      @JsonValue(r'place_edit')
      placeEdit(r'place_edit');

  const MfSyncMutationEntity(this.value);

  final String value;

  @override
  String toString() => value;
}
