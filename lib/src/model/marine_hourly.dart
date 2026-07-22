import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'marine_hourly.g.dart';

/// Hourly marine series. Only requested variables are non-null.
@JsonSerializable()
class MarineHourly {
  const MarineHourly({
    required this.time,
    this.waveHeight,
    this.waveDirection,
    this.wavePeriod,
    this.wavePeakPeriod,
    this.windWaveHeight,
    this.windWaveDirection,
    this.windWavePeriod,
    this.windWavePeakPeriod,
    this.swellWaveHeight,
    this.swellWaveDirection,
    this.swellWavePeriod,
    this.swellWavePeakPeriod,
    this.secondarySwellWaveHeight,
    this.secondarySwellWavePeriod,
    this.secondarySwellWaveDirection,
    this.tertiarySwellWaveHeight,
    this.tertiarySwellWavePeriod,
    this.tertiarySwellWaveDirection,
    this.seaLevelHeightMsl,
    this.seaSurfaceTemperature,
    this.oceanCurrentVelocity,
    this.oceanCurrentDirection,
    this.invertBarometerHeight,
  });

  factory MarineHourly.fromJson(Map<String, dynamic> json) =>
      _$MarineHourlyFromJson(json);

  /// Timestamps every other series here is indexed by.
  @TimeListConverter()
  final List<DateTime> time;

  @JsonKey(name: 'wave_height')
  final List<double?>? waveHeight;

  @JsonKey(name: 'wave_direction')
  final List<double?>? waveDirection;

  @JsonKey(name: 'wave_period')
  final List<double?>? wavePeriod;

  @JsonKey(name: 'wave_peak_period')
  final List<double?>? wavePeakPeriod;

  @JsonKey(name: 'wind_wave_height')
  final List<double?>? windWaveHeight;

  @JsonKey(name: 'wind_wave_direction')
  final List<double?>? windWaveDirection;

  @JsonKey(name: 'wind_wave_period')
  final List<double?>? windWavePeriod;

  @JsonKey(name: 'wind_wave_peak_period')
  final List<double?>? windWavePeakPeriod;

  @JsonKey(name: 'swell_wave_height')
  final List<double?>? swellWaveHeight;

  @JsonKey(name: 'swell_wave_direction')
  final List<double?>? swellWaveDirection;

  @JsonKey(name: 'swell_wave_period')
  final List<double?>? swellWavePeriod;

  @JsonKey(name: 'swell_wave_peak_period')
  final List<double?>? swellWavePeakPeriod;

  @JsonKey(name: 'secondary_swell_wave_height')
  final List<double?>? secondarySwellWaveHeight;

  @JsonKey(name: 'secondary_swell_wave_period')
  final List<double?>? secondarySwellWavePeriod;

  @JsonKey(name: 'secondary_swell_wave_direction')
  final List<double?>? secondarySwellWaveDirection;

  @JsonKey(name: 'tertiary_swell_wave_height')
  final List<double?>? tertiarySwellWaveHeight;

  @JsonKey(name: 'tertiary_swell_wave_period')
  final List<double?>? tertiarySwellWavePeriod;

  @JsonKey(name: 'tertiary_swell_wave_direction')
  final List<double?>? tertiarySwellWaveDirection;

  @JsonKey(name: 'sea_level_height_msl')
  final List<double?>? seaLevelHeightMsl;

  @JsonKey(name: 'sea_surface_temperature')
  final List<double?>? seaSurfaceTemperature;

  @JsonKey(name: 'ocean_current_velocity')
  final List<double?>? oceanCurrentVelocity;

  @JsonKey(name: 'ocean_current_direction')
  final List<double?>? oceanCurrentDirection;

  @JsonKey(name: 'invert_barometer_height')
  final List<double?>? invertBarometerHeight;

  Map<String, dynamic> toJson() => _$MarineHourlyToJson(this);
}
