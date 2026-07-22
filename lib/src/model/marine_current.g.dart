// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_current.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineCurrent _$MarineCurrentFromJson(
  Map<String, dynamic> json,
) => MarineCurrent(
  time: const TimeConverter().fromJson(json['time'] as Object),
  interval: (json['interval'] as num?)?.toInt(),
  waveHeight: (json['wave_height'] as num?)?.toDouble(),
  waveDirection: (json['wave_direction'] as num?)?.toDouble(),
  wavePeriod: (json['wave_period'] as num?)?.toDouble(),
  wavePeakPeriod: (json['wave_peak_period'] as num?)?.toDouble(),
  windWaveHeight: (json['wind_wave_height'] as num?)?.toDouble(),
  windWaveDirection: (json['wind_wave_direction'] as num?)?.toDouble(),
  windWavePeriod: (json['wind_wave_period'] as num?)?.toDouble(),
  windWavePeakPeriod: (json['wind_wave_peak_period'] as num?)?.toDouble(),
  swellWaveHeight: (json['swell_wave_height'] as num?)?.toDouble(),
  swellWaveDirection: (json['swell_wave_direction'] as num?)?.toDouble(),
  swellWavePeriod: (json['swell_wave_period'] as num?)?.toDouble(),
  swellWavePeakPeriod: (json['swell_wave_peak_period'] as num?)?.toDouble(),
  secondarySwellWaveHeight: (json['secondary_swell_wave_height'] as num?)
      ?.toDouble(),
  secondarySwellWavePeriod: (json['secondary_swell_wave_period'] as num?)
      ?.toDouble(),
  secondarySwellWaveDirection: (json['secondary_swell_wave_direction'] as num?)
      ?.toDouble(),
  tertiarySwellWaveHeight: (json['tertiary_swell_wave_height'] as num?)
      ?.toDouble(),
  tertiarySwellWavePeriod: (json['tertiary_swell_wave_period'] as num?)
      ?.toDouble(),
  tertiarySwellWaveDirection: (json['tertiary_swell_wave_direction'] as num?)
      ?.toDouble(),
  seaLevelHeightMsl: (json['sea_level_height_msl'] as num?)?.toDouble(),
  seaSurfaceTemperature: (json['sea_surface_temperature'] as num?)?.toDouble(),
  oceanCurrentVelocity: (json['ocean_current_velocity'] as num?)?.toDouble(),
  oceanCurrentDirection: (json['ocean_current_direction'] as num?)?.toDouble(),
  invertBarometerHeight: (json['invert_barometer_height'] as num?)?.toDouble(),
);

Map<String, dynamic> _$MarineCurrentToJson(MarineCurrent instance) =>
    <String, dynamic>{
      'time': const TimeConverter().toJson(instance.time),
      'interval': ?instance.interval,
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
