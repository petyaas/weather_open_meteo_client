import 'api_param.dart';

/// River discharge variables, all at daily resolution.
enum FloodParam implements ApiParam {
  riverDischarge('river_discharge'),
  riverDischargeMean('river_discharge_mean'),
  riverDischargeMedian('river_discharge_median'),
  riverDischargeMax('river_discharge_max'),
  riverDischargeMin('river_discharge_min'),
  riverDischargeP25('river_discharge_p25'),
  riverDischargeP75('river_discharge_p75');

  const FloodParam(this.value);

  @override
  final String value;
}
