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
  secondarySwellWaveHeight:
      (json['secondary_swell_wave_height'] as num?)?.toDouble(),
  secondarySwellWavePeriod:
      (json['secondary_swell_wave_period'] as num?)?.toDouble(),
  secondarySwellWaveDirection:
      (json['secondary_swell_wave_direction'] as num?)?.toDouble(),
  tertiarySwellWaveHeight:
      (json['tertiary_swell_wave_height'] as num?)?.toDouble(),
  tertiarySwellWavePeriod:
      (json['tertiary_swell_wave_period'] as num?)?.toDouble(),
  tertiarySwellWaveDirection:
      (json['tertiary_swell_wave_direction'] as num?)?.toDouble(),
  seaLevelHeightMsl: (json['sea_level_height_msl'] as num?)?.toDouble(),
  seaSurfaceTemperature: (json['sea_surface_temperature'] as num?)?.toDouble(),
  oceanCurrentVelocity: (json['ocean_current_velocity'] as num?)?.toDouble(),
  oceanCurrentDirection: (json['ocean_current_direction'] as num?)?.toDouble(),
  invertBarometerHeight: (json['invert_barometer_height'] as num?)?.toDouble(),
);

Map<String, dynamic> _$MarineCurrentToJson(
  MarineCurrent instance,
) => <String, dynamic>{
  'time': const TimeConverter().toJson(instance.time),
  if (instance.interval case final value?) 'interval': value,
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
