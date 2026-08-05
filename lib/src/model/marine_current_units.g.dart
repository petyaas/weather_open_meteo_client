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

Map<String, dynamic> _$MarineCurrentUnitsToJson(
  MarineCurrentUnits instance,
) => <String, dynamic>{
  if (instance.time case final value?) 'time': value,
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
