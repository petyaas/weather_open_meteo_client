import 'package:json_annotation/json_annotation.dart';

part 'marine_current_units.g.dart';

/// Units of each value in [MarineCurrent].
@JsonSerializable()
class MarineCurrentUnits {
  const MarineCurrentUnits({
    this.time,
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

  factory MarineCurrentUnits.fromJson(Map<String, dynamic> json) =>
      _$MarineCurrentUnitsFromJson(json);

  final String? time;

  final String? interval;

  @JsonKey(name: 'wave_height')
  final String? waveHeight;

  @JsonKey(name: 'wave_direction')
  final String? waveDirection;

  @JsonKey(name: 'wave_period')
  final String? wavePeriod;

  @JsonKey(name: 'wave_peak_period')
  final String? wavePeakPeriod;

  @JsonKey(name: 'wind_wave_height')
  final String? windWaveHeight;

  @JsonKey(name: 'wind_wave_direction')
  final String? windWaveDirection;

  @JsonKey(name: 'wind_wave_period')
  final String? windWavePeriod;

  @JsonKey(name: 'wind_wave_peak_period')
  final String? windWavePeakPeriod;

  @JsonKey(name: 'swell_wave_height')
  final String? swellWaveHeight;

  @JsonKey(name: 'swell_wave_direction')
  final String? swellWaveDirection;

  @JsonKey(name: 'swell_wave_period')
  final String? swellWavePeriod;

  @JsonKey(name: 'swell_wave_peak_period')
  final String? swellWavePeakPeriod;

  @JsonKey(name: 'secondary_swell_wave_height')
  final String? secondarySwellWaveHeight;

  @JsonKey(name: 'secondary_swell_wave_period')
  final String? secondarySwellWavePeriod;

  @JsonKey(name: 'secondary_swell_wave_direction')
  final String? secondarySwellWaveDirection;

  @JsonKey(name: 'tertiary_swell_wave_height')
  final String? tertiarySwellWaveHeight;

  @JsonKey(name: 'tertiary_swell_wave_period')
  final String? tertiarySwellWavePeriod;

  @JsonKey(name: 'tertiary_swell_wave_direction')
  final String? tertiarySwellWaveDirection;

  @JsonKey(name: 'sea_level_height_msl')
  final String? seaLevelHeightMsl;

  @JsonKey(name: 'sea_surface_temperature')
  final String? seaSurfaceTemperature;

  @JsonKey(name: 'ocean_current_velocity')
  final String? oceanCurrentVelocity;

  @JsonKey(name: 'ocean_current_direction')
  final String? oceanCurrentDirection;

  @JsonKey(name: 'invert_barometer_height')
  final String? invertBarometerHeight;

  Map<String, dynamic> toJson() => _$MarineCurrentUnitsToJson(this);
}
