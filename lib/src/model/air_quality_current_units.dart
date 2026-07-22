import 'package:json_annotation/json_annotation.dart';

part 'air_quality_current_units.g.dart';

/// Units of each value in [AirQualityCurrent].
@JsonSerializable()
class AirQualityCurrentUnits {
  const AirQualityCurrentUnits({
    this.time,
    this.interval,
    this.pm10,
    this.pm25,
    this.carbonMonoxide,
    this.nitrogenDioxide,
    this.sulphurDioxide,
    this.ozone,
    this.carbonDioxide,
    this.ammonia,
    this.aerosolOpticalDepth,
    this.methane,
    this.dust,
    this.uvIndex,
    this.uvIndexClearSky,
    this.alderPollen,
    this.birchPollen,
    this.grassPollen,
    this.mugwortPollen,
    this.olivePollen,
    this.ragweedPollen,
    this.europeanAqi,
    this.europeanAqiPm25,
    this.europeanAqiPm10,
    this.europeanAqiNitrogenDioxide,
    this.europeanAqiOzone,
    this.europeanAqiSulphurDioxide,
    this.usAqi,
    this.usAqiPm25,
    this.usAqiPm10,
    this.usAqiNitrogenDioxide,
    this.usAqiOzone,
    this.usAqiSulphurDioxide,
    this.usAqiCarbonMonoxide,
  });

  factory AirQualityCurrentUnits.fromJson(Map<String, dynamic> json) =>
      _$AirQualityCurrentUnitsFromJson(json);

  final String? time;

  final String? interval;

  final String? pm10;

  @JsonKey(name: 'pm2_5')
  final String? pm25;

  @JsonKey(name: 'carbon_monoxide')
  final String? carbonMonoxide;

  @JsonKey(name: 'nitrogen_dioxide')
  final String? nitrogenDioxide;

  @JsonKey(name: 'sulphur_dioxide')
  final String? sulphurDioxide;

  final String? ozone;

  @JsonKey(name: 'carbon_dioxide')
  final String? carbonDioxide;

  final String? ammonia;

  @JsonKey(name: 'aerosol_optical_depth')
  final String? aerosolOpticalDepth;

  final String? methane;

  final String? dust;

  @JsonKey(name: 'uv_index')
  final String? uvIndex;

  @JsonKey(name: 'uv_index_clear_sky')
  final String? uvIndexClearSky;

  @JsonKey(name: 'alder_pollen')
  final String? alderPollen;

  @JsonKey(name: 'birch_pollen')
  final String? birchPollen;

  @JsonKey(name: 'grass_pollen')
  final String? grassPollen;

  @JsonKey(name: 'mugwort_pollen')
  final String? mugwortPollen;

  @JsonKey(name: 'olive_pollen')
  final String? olivePollen;

  @JsonKey(name: 'ragweed_pollen')
  final String? ragweedPollen;

  @JsonKey(name: 'european_aqi')
  final String? europeanAqi;

  @JsonKey(name: 'european_aqi_pm2_5')
  final String? europeanAqiPm25;

  @JsonKey(name: 'european_aqi_pm10')
  final String? europeanAqiPm10;

  @JsonKey(name: 'european_aqi_nitrogen_dioxide')
  final String? europeanAqiNitrogenDioxide;

  @JsonKey(name: 'european_aqi_ozone')
  final String? europeanAqiOzone;

  @JsonKey(name: 'european_aqi_sulphur_dioxide')
  final String? europeanAqiSulphurDioxide;

  @JsonKey(name: 'us_aqi')
  final String? usAqi;

  @JsonKey(name: 'us_aqi_pm2_5')
  final String? usAqiPm25;

  @JsonKey(name: 'us_aqi_pm10')
  final String? usAqiPm10;

  @JsonKey(name: 'us_aqi_nitrogen_dioxide')
  final String? usAqiNitrogenDioxide;

  @JsonKey(name: 'us_aqi_ozone')
  final String? usAqiOzone;

  @JsonKey(name: 'us_aqi_sulphur_dioxide')
  final String? usAqiSulphurDioxide;

  @JsonKey(name: 'us_aqi_carbon_monoxide')
  final String? usAqiCarbonMonoxide;

  Map<String, dynamic> toJson() => _$AirQualityCurrentUnitsToJson(this);
}
