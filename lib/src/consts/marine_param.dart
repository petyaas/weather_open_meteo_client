import 'api_param.dart';

/// Wave, swell and ocean current variables at hourly resolution.
enum MarineHourlyParam implements ApiParam {
  waveHeight('wave_height'),
  waveDirection('wave_direction'),
  wavePeriod('wave_period'),
  wavePeakPeriod('wave_peak_period'),
  windWaveHeight('wind_wave_height'),
  windWaveDirection('wind_wave_direction'),
  windWavePeriod('wind_wave_period'),
  windWavePeakPeriod('wind_wave_peak_period'),
  swellWaveHeight('swell_wave_height'),
  swellWaveDirection('swell_wave_direction'),
  swellWavePeriod('swell_wave_period'),
  swellWavePeakPeriod('swell_wave_peak_period'),
  secondarySwellWaveHeight('secondary_swell_wave_height'),
  secondarySwellWavePeriod('secondary_swell_wave_period'),
  secondarySwellWaveDirection('secondary_swell_wave_direction'),
  tertiarySwellWaveHeight('tertiary_swell_wave_height'),
  tertiarySwellWavePeriod('tertiary_swell_wave_period'),
  tertiarySwellWaveDirection('tertiary_swell_wave_direction'),
  seaLevelHeightMsl('sea_level_height_msl'),
  seaSurfaceTemperature('sea_surface_temperature'),
  oceanCurrentVelocity('ocean_current_velocity'),
  oceanCurrentDirection('ocean_current_direction'),
  invertBarometerHeight('invert_barometer_height');

  const MarineHourlyParam(this.value);

  @override
  final String value;
}

/// Wave and swell aggregations at daily resolution.
enum MarineDailyParam implements ApiParam {
  waveHeightMax('wave_height_max'),
  waveDirectionDominant('wave_direction_dominant'),
  wavePeriodMax('wave_period_max'),
  windWaveHeightMax('wind_wave_height_max'),
  windWaveDirectionDominant('wind_wave_direction_dominant'),
  windWavePeriodMax('wind_wave_period_max'),
  windWavePeakPeriodMax('wind_wave_peak_period_max'),
  swellWaveHeightMax('swell_wave_height_max'),
  swellWaveDirectionDominant('swell_wave_direction_dominant'),
  swellWavePeriodMax('swell_wave_period_max'),
  swellWavePeakPeriodMax('swell_wave_peak_period_max');

  const MarineDailyParam(this.value);

  @override
  final String value;
}
