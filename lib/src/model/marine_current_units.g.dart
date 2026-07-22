// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_current_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineCurrentUnits _$MarineCurrentUnitsFromJson(Map<String, dynamic> json) =>
    MarineCurrentUnits(
      time: json['time'] as String?,
      interval: json['interval'] as String?,
      waveHeight: json['wave_height'] as String?,
      waveDirection: json['wave_direction'] as String?,
      wavePeriod: json['wave_period'] as String?,
      wavePeakPeriod: json['wave_peak_period'] as String?,
      windWaveHeight: json['wind_wave_height'] as String?,
      windWaveDirection: json['wind_wave_direction'] as String?,
      windWavePeriod: json['wind_wave_period'] as String?,
      windWavePeakPeriod: json['wind_wave_peak_period'] as String?,
      swellWaveHeight: json['swell_wave_height'] as String?,
      swellWaveDirection: json['swell_wave_direction'] as String?,
      swellWavePeriod: json['swell_wave_period'] as String?,
      swellWavePeakPeriod: json['swell_wave_peak_period'] as String?,
      secondarySwellWaveHeight: json['secondary_swell_wave_height'] as String?,
      secondarySwellWavePeriod: json['secondary_swell_wave_period'] as String?,
      secondarySwellWaveDirection:
          json['secondary_swell_wave_direction'] as String?,
      tertiarySwellWaveHeight: json['tertiary_swell_wave_height'] as String?,
      tertiarySwellWavePeriod: json['tertiary_swell_wave_period'] as String?,
      tertiarySwellWaveDirection:
          json['tertiary_swell_wave_direction'] as String?,
      seaLevelHeightMsl: json['sea_level_height_msl'] as String?,
      seaSurfaceTemperature: json['sea_surface_temperature'] as String?,
      oceanCurrentVelocity: json['ocean_current_velocity'] as String?,
      oceanCurrentDirection: json['ocean_current_direction'] as String?,
      invertBarometerHeight: json['invert_barometer_height'] as String?,
    );

Map<String, dynamic> _$MarineCurrentUnitsToJson(MarineCurrentUnits instance) =>
    <String, dynamic>{
      'time': ?instance.time,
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
