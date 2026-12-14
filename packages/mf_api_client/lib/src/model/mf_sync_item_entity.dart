//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MfSyncItemEntity {
      @JsonValue(r'customer')
      customer(r'customer'),
      @JsonValue(r'loan')
      loan(r'loan'),
      @JsonValue(r'collection')
      collection(r'collection'),
      @JsonValue(r'visit')
      visit(r'visit'),
      @JsonValue(r'note')
      note(r'note'),
      @JsonValue(r'promise')
      promise(r'promise'),
      @JsonValue(r'pin_proposal')
      pinProposal(r'pin_proposal'),
      @JsonValue(r'attendance_day')
      attendanceDay(r'attendance_day'),
      @JsonValue(r'leave_request')
      leaveRequest(r'leave_request'),
      @JsonValue(r'notice')
      notice(r'notice'),
      @JsonValue(r'notification')
      notification(r'notification'),
      @JsonValue(r'branch')
      branch(r'branch'),
      @JsonValue(r'samity')
      samity(r'samity'),
      @JsonValue(r'staff')
      staff(r'staff'),
      @JsonValue(r'shift')
      shift(r'shift'),
      @JsonValue(r'holiday')
      holiday(r'holiday'),
      @JsonValue(r'place')
      place(r'place');

  const MfSyncItemEntity(this.value);

  final String value;

  @override
  String toString() => value;
}
