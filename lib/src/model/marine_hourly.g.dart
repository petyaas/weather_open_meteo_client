// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineHourly _$MarineHourlyFromJson(Map<String, dynamic> json) => MarineHourly(
  time: const TimeListConverter().fromJson(json['time'] as List),
  waveHeight: (json['wave_height'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  waveDirection: (json['wave_direction'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  wavePeriod: (json['wave_period'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  wavePeakPeriod: (json['wave_peak_period'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windWaveHeight: (json['wind_wave_height'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windWaveDirection: (json['wind_wave_direction'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windWavePeriod: (json['wind_wave_period'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  windWavePeakPeriod: (json['wind_wave_peak_period'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  swellWaveHeight: (json['swell_wave_height'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  swellWaveDirection: (json['swell_wave_direction'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  swellWavePeriod: (json['swell_wave_period'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  swellWavePeakPeriod: (json['swell_wave_peak_period'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  secondarySwellWaveHeight:
      (json['secondary_swell_wave_height'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  secondarySwellWavePeriod:
      (json['secondary_swell_wave_period'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  secondarySwellWaveDirection:
      (json['secondary_swell_wave_direction'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  tertiarySwellWaveHeight:
      (json['tertiary_swell_wave_height'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  tertiarySwellWavePeriod:
      (json['tertiary_swell_wave_period'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  tertiarySwellWaveDirection:
      (json['tertiary_swell_wave_direction'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  seaLevelHeightMsl: (json['sea_level_height_msl'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  seaSurfaceTemperature: (json['sea_surface_temperature'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  oceanCurrentVelocity: (json['ocean_current_velocity'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  oceanCurrentDirection: (json['ocean_current_direction'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  invertBarometerHeight: (json['invert_barometer_height'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$MarineHourlyToJson(MarineHourly instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'wave_height': ?instance.waveHeight,
      'wave_direction': ?instance.waveDirection,
      'wave_period': ?instance.wavePeriod,
      'wave_peak_period': ?instance.wavePeakPeriod,
      'wind_wave_height': ?instance.windWaveHeight,
      'wind_wave_direction': ?instance.windWaveDirection,
      'wind_wave_period': ?instance.windWavePeriod,
      'wind_wave_peak_period': ?instance.windWavePeakPeriod,
      'swell_wave_height': ?instance.swellWaveHeight,
      'swell_wave_direction': ?instance.swellWaveDirection,
      'swell_wave_period': ?instance.swellWavePeriod,
      'swell_wave_peak_period': ?instance.swellWavePeakPeriod,
      'secondary_swell_wave_height': ?instance.secondarySwellWaveHeight,
      'secondary_swell_wave_period': ?instance.secondarySwellWavePeriod,
      'secondary_swell_wave_direction': ?instance.secondarySwellWaveDirection,
      'tertiary_swell_wave_height': ?instance.tertiarySwellWaveHeight,
      'tertiary_swell_wave_period': ?instance.tertiarySwellWavePeriod,
      'tertiary_swell_wave_direction': ?instance.tertiarySwellWaveDirection,
      'sea_level_height_msl': ?instance.seaLevelHeightMsl,
      'sea_surface_temperature': ?instance.seaSurfaceTemperature,
      'ocean_current_velocity': ?instance.oceanCurrentVelocity,
      'ocean_current_direction': ?instance.oceanCurrentDirection,
      'invert_barometer_height': ?instance.invertBarometerHeight,
    };
