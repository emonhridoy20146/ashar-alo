//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MapProviderId {
      @JsonValue(r'osm')
      osm(r'osm'),
      @JsonValue(r'barikoi')
      barikoi(r'barikoi'),
      @JsonValue(r'google')
      google(r'google'),
      @JsonValue(r'maptiler')
      maptiler(r'maptiler'),
      @JsonValue(r'custom')
      custom(r'custom');

  const MapProviderId(this.value);

  final String value;

  @override
  String toString() => value;
}
