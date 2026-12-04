//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MfPayState {
      @JsonValue(r'bad')
      bad(r'bad'),
      @JsonValue(r'missedMany')
      missedMany(r'missedMany'),
      @JsonValue(r'missedOne')
      missedOne(r'missedOne'),
      @JsonValue(r'dueToday')
      dueToday(r'dueToday'),
      @JsonValue(r'onTrack')
      onTrack(r'onTrack'),
      @JsonValue(r'paidOff')
      paidOff(r'paidOff');

  const MfPayState(this.value);

  final String value;

  @override
  String toString() => value;
}
