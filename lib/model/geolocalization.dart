import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first

class Geolocalization {
  final String lat;
  final String lng;
  
  const Geolocalization({
    required this.lat,
    required this.lng,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lat': lat,
      'lng': lng,
    };
  }

  factory Geolocalization.fromMap(Map<String, dynamic> map) {
    return Geolocalization(
      lat: map['lat'] as String,
      lng: map['lng'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Geolocalization.fromJson(String source) => Geolocalization.fromMap(json.decode(source) as Map<String, dynamic>);
}
