import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Disambiguating a place name, then batching elevation lookups.
///
/// Many names are ambiguous — there are dozens of Springfields — so
/// [OpenMeteoApi.searchLocations] returns candidates with enough context to
/// choose between them, while [OpenMeteoApi.findLocation] just takes the best
/// match.
///
/// Run with `dart run example/geocoding_elevation_example.dart [name]`.
Future<void> main(List<String> args) async {
  final geocoder = OpenMeteoApi();
  final elevations = ElevationApi();

  try {
    final query = args.isEmpty ? 'Springfield' : args.join(' ');
    final places = await geocoder.searchLocations(query, count: 8);

    if (places.isEmpty) {
      print('Nothing matches "$query".');
      return;
    }

    print('${places.length} places match "$query":\n');

    // One request for every coordinate, rather than one request each.
    final heights = await elevations.getElevations(
      coordinates: [
        for (final place in places)
          (latitude: place.latitude, longitude: place.longitude),
      ],
    );

    for (var i = 0; i < places.length; i++) {
      final place = places[i];
      final where = [
        place.admin1,
        place.country,
      ].whereType<String>().join(', ');
      print('  ${place.name.padRight(16)} $where');
      print(
        '  ${' ' * 16} ${place.latitude}, ${place.longitude}  '
        '${heights[i]} m  '
        '${place.population == null ? '' : 'pop ${place.population}'}',
      );
    }

    // Localised names, when the gazetteer has them.
    final localised = await geocoder.searchLocations(
      'Munich',
      count: 1,
      language: 'de',
    );
    if (localised.isNotEmpty) {
      print('\n"Munich" in German: ${localised.single.name}');
    }
  } on OpenMeteoException catch (error) {
    print('Failed: ${error.message}');
  } finally {
    geocoder.close();
    elevations.close();
  }
}
