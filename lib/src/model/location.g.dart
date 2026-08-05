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
  if (instance.elevation case final value?) 'elevation': value,
  if (instance.country case final value?) 'country': value,
  if (instance.countryCode case final value?) 'country_code': value,
  if (instance.admin1 case final value?) 'admin1': value,
  if (instance.admin2 case final value?) 'admin2': value,
  if (instance.timezone case final value?) 'timezone': value,
  if (instance.population case final value?) 'population': value,
  if (instance.featureCode case final value?) 'feature_code': value,
};
