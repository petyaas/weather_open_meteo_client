import 'package:json_annotation/json_annotation.dart';

part 'minutely15_units.g.dart';

/// Units of each series in [Minutely15Weather].
@JsonSerializable()
class Minutely15Units {
  const Minutely15Units({
    this.time,
    this.temperature2m,
    this.relativeHumidity2m,
    this.dewPoint2m,
    this.apparentTemperature,
    this.precipitation,
    this.rain,
    this.snowfall,
    this.snowfallHeight,
    this.freezingLevelHeight,
    this.sunshineDuration,
    this.weatherCode,
    this.windSpeed10m,
    this.windSpeed80m,
    this.windDirection10m,
    this.windDirection80m,
    this.windGusts10m,
    this.visibility,
    this.cape,
    this.lightningPotential,
    this.isDay,
    this.hail,
    this.shortwaveRadiation,
    this.directRadiation,
    this.diffuseRadiation,
    this.directNormalIrradiance,
    this.globalTiltedIrradiance,
    this.shortwaveRadiationInstant,
    this.directRadiationInstant,
    this.diffuseRadiationInstant,
    this.directNormalIrradianceInstant,
    this.globalTiltedIrradianceInstant,
  });

  factory Minutely15Units.fromJson(Map<String, dynamic> json) =>
      _$Minutely15UnitsFromJson(json);

  final String? time;

  @JsonKey(name: 'temperature_2m')
  final String? temperature2m;

  @JsonKey(name: 'relative_humidity_2m')
  final String? relativeHumidity2m;

  @JsonKey(name: 'dew_point_2m')
  final String? dewPoint2m;

  @JsonKey(name: 'apparent_temperature')
  final String? apparentTemperature;

  final String? precipitation;

  final String? rain;

  final String? snowfall;

  @JsonKey(name: 'snowfall_height')
  final String? snowfallHeight;

  @JsonKey(name: 'freezing_level_height')
  final String? freezingLevelHeight;

  @JsonKey(name: 'sunshine_duration')
  final String? sunshineDuration;

  @JsonKey(name: 'weather_code')
  final String? weatherCode;

  @JsonKey(name: 'wind_speed_10m')
  final String? windSpeed10m;

  @JsonKey(name: 'wind_speed_80m')
  final String? windSpeed80m;

  @JsonKey(name: 'wind_direction_10m')
  final String? windDirection10m;

  @JsonKey(name: 'wind_direction_80m')
  final String? windDirection80m;

  @JsonKey(name: 'wind_gusts_10m')
  final String? windGusts10m;

  final String? visibility;

  final String? cape;

  @JsonKey(name: 'lightning_potential')
  final String? lightningPotential;

  @JsonKey(name: 'is_day')
  final String? isDay;

  final String? hail;

  @JsonKey(name: 'shortwave_radiation')
  final String? shortwaveRadiation;

  @JsonKey(name: 'direct_radiation')
  final String? directRadiation;

  @JsonKey(name: 'diffuse_radiation')
  final String? diffuseRadiation;

  @JsonKey(name: 'direct_normal_irradiance')
  final String? directNormalIrradiance;

  @JsonKey(name: 'global_tilted_irradiance')
  final String? globalTiltedIrradiance;

  @JsonKey(name: 'shortwave_radiation_instant')
  final String? shortwaveRadiationInstant;

  @JsonKey(name: 'direct_radiation_instant')
  final String? directRadiationInstant;

  @JsonKey(name: 'diffuse_radiation_instant')
  final String? diffuseRadiationInstant;

  @JsonKey(name: 'direct_normal_irradiance_instant')
  final String? directNormalIrradianceInstant;

  @JsonKey(name: 'global_tilted_irradiance_instant')
  final String? globalTiltedIrradianceInstant;

  Map<String, dynamic> toJson() => _$Minutely15UnitsToJson(this);
}
