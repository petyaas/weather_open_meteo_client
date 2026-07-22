import 'package:json_annotation/json_annotation.dart';

import 'converters.dart';

part 'marine_current.g.dart';

/// Current sea state. Only requested variables are non-null.
@JsonSerializable()
class MarineCurrent {
  const MarineCurrent({
    required this.time,
    this.interval,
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

  factory MarineCurrent.fromJson(Map<String, dynamic> json) =>
      _$MarineCurrentFromJson(json);

  /// Timestamp these values were measured at.
  @TimeConverter()
  final DateTime time;

  /// Length of the averaging interval, in seconds.
  final int? interval;

  @JsonKey(name: 'wave_height')
  final double? waveHeight;

  @JsonKey(name: 'wave_direction')
  final double? waveDirection;

  @JsonKey(name: 'wave_period')
  final double? wavePeriod;

  @JsonKey(name: 'wave_peak_period')
  final double? wavePeakPeriod;

  @JsonKey(name: 'wind_wave_height')
  final double? windWaveHeight;

  @JsonKey(name: 'wind_wave_direction')
  final double? windWaveDirection;

  @JsonKey(name: 'wind_wave_period')
  final double? windWavePeriod;

  @JsonKey(name: 'wind_wave_peak_period')
  final double? windWavePeakPeriod;

  @JsonKey(name: 'swell_wave_height')
  final double? swellWaveHeight;

  @JsonKey(name: 'swell_wave_direction')
  final double? swellWaveDirection;

  @JsonKey(name: 'swell_wave_period')
  final double? swellWavePeriod;

  @JsonKey(name: 'swell_wave_peak_period')
  final double? swellWavePeakPeriod;

  @JsonKey(name: 'secondary_swell_wave_height')
  final double? secondarySwellWaveHeight;

  @JsonKey(name: 'secondary_swell_wave_period')
  final double? secondarySwellWavePeriod;

  @JsonKey(name: 'secondary_swell_wave_direction')
  final double? secondarySwellWaveDirection;

  @JsonKey(name: 'tertiary_swell_wave_height')
  final double? tertiarySwellWaveHeight;

  @JsonKey(name: 'tertiary_swell_wave_period')
  final double? tertiarySwellWavePeriod;

  @JsonKey(name: 'tertiary_swell_wave_direction')
  final double? tertiarySwellWaveDirection;

  @JsonKey(name: 'sea_level_height_msl')
  final double? seaLevelHeightMsl;

  @JsonKey(name: 'sea_surface_temperature')
  final double? seaSurfaceTemperature;

  @JsonKey(name: 'ocean_current_velocity')
  final double? oceanCurrentVelocity;

  @JsonKey(name: 'ocean_current_direction')
  final double? oceanCurrentDirection;

  @JsonKey(name: 'invert_barometer_height')
  final double? invertBarometerHeight;

  Map<String, dynamic> toJson() => _$MarineCurrentToJson(this);
}
