// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marine_hourly.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarineHourly _$MarineHourlyFromJson(Map<String, dynamic> json) => MarineHourly(
  time: const TimeListConverter().fromJson(json['time'] as List),
  waveHeight:
      (json['wave_height'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  waveDirection:
      (json['wave_direction'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  wavePeriod:
      (json['wave_period'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  wavePeakPeriod:
      (json['wave_peak_period'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWaveHeight:
      (json['wind_wave_height'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWaveDirection:
      (json['wind_wave_direction'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWavePeriod:
      (json['wind_wave_period'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windWavePeakPeriod:
      (json['wind_wave_peak_period'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWaveHeight:
      (json['swell_wave_height'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWaveDirection:
      (json['swell_wave_direction'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWavePeriod:
      (json['swell_wave_period'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  swellWavePeakPeriod:
      (json['swell_wave_peak_period'] as List<dynamic>?)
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
  seaLevelHeightMsl:
      (json['sea_level_height_msl'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  seaSurfaceTemperature:
      (json['sea_surface_temperature'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  oceanCurrentVelocity:
      (json['ocean_current_velocity'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  oceanCurrentDirection:
      (json['ocean_current_direction'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  invertBarometerHeight:
      (json['invert_barometer_height'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
);

Map<String, dynamic> _$MarineHourlyToJson(
  MarineHourly instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
  if (instance.waveHeight case final value?) 'wave_height': value,
  if (instance.waveDirection case final value?) 'wave_direction': value,
  if (instance.wavePeriod case final value?) 'wave_period': value,
  if (instance.wavePeakPeriod case final value?) 'wave_peak_period': value,
  if (instance.windWaveHeight case final value?) 'wind_wave_height': value,
  if (instance.windWaveDirection case final value?)
    'wind_wave_direction': value,
  if (instance.windWavePeriod case final value?) 'wind_wave_period': value,
  if (instance.windWavePeakPeriod case final value?)
    'wind_wave_peak_period': value,
  if (instance.swellWaveHeight case final value?) 'swell_wave_height': value,
  if (instance.swellWaveDirection case final value?)
    'swell_wave_direction': value,
  if (instance.swellWavePeriod case final value?) 'swell_wave_period': value,
  if (instance.swellWavePeakPeriod case final value?)
    'swell_wave_peak_period': value,
  if (instance.secondarySwellWaveHeight case final value?)
    'secondary_swell_wave_height': value,
  if (instance.secondarySwellWavePeriod case final value?)
    'secondary_swell_wave_period': value,
  if (instance.secondarySwellWaveDirection case final value?)
    'secondary_swell_wave_direction': value,
  if (instance.tertiarySwellWaveHeight case final value?)
    'tertiary_swell_wave_height': value,
  if (instance.tertiarySwellWavePeriod case final value?)
    'tertiary_swell_wave_period': value,
  if (instance.tertiarySwellWaveDirection case final value?)
    'tertiary_swell_wave_direction': value,
  if (instance.seaLevelHeightMsl case final value?)
    'sea_level_height_msl': value,
  if (instance.seaSurfaceTemperature case final value?)
    'sea_surface_temperature': value,
  if (instance.oceanCurrentVelocity case final value?)
    'ocean_current_velocity': value,
  if (instance.oceanCurrentDirection case final value?)
    'ocean_current_direction': value,
  if (instance.invertBarometerHeight case final value?)
    'invert_barometer_height': value,
};
