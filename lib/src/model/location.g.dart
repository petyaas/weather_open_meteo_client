// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  elevation: (json['elevation'] as num?)?.toDouble(),
  country: json['country'] as String?,
  countryCode: json['country_code'] as String?,
  admin1: json['admin1'] as String?,
  admin2: json['admin2'] as String?,
  timezone: json['timezone'] as String?,
  population: (json['population'] as num?)?.toInt(),
  featureCode: json['feature_code'] as String?,
);

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'elevation': ?instance.elevation,
  'country': ?instance.country,
  'country_code': ?instance.countryCode,
  'admin1': ?instance.admin1,
  'admin2': ?instance.admin2,
  'timezone': ?instance.timezone,
  'population': ?instance.population,
  'feature_code': ?instance.featureCode,
};
