import 'dart:convert';

import 'package:http/http.dart' as http;

import '../consts/api_param.dart';

/// Shared HTTP plumbing for every Open-Meteo endpoint.
///
/// Holds the client, performs the request, and maps transport failures,
/// non-200 responses and malformed bodies onto package exceptions. Subclasses
/// only build the query and parse the decoded JSON.
abstract class OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned [httpClient].
  ///
  /// [baseUri] points the client at another server than the public
  /// Open-Meteo one, such as a self-hosted instance:
  ///
  /// ```dart
  /// final api = OpenMeteoApi(baseUri: Uri.parse('http://localhost:8080'));
  /// ```
  ///
  /// Its scheme, host, port and path prefix replace the public host; the
  /// endpoint path (`/v1/forecast`, ...) is appended to the prefix. Query
  /// parameters on [baseUri] are sent with every request, which suits an
  /// `apikey` for the commercial servers. Throws [ArgumentError] unless
  /// [baseUri] is an absolute `http` or `https` URI.
  ///
  /// [userAgent] is sent as the `User-Agent` header of every request. Name
  /// your app here: Open-Meteo uses it to tell apps apart, so your traffic is
  /// not lumped in with every other client of this package. Browsers do not
  /// let a page set this header, so it has no effect on the web.
  OpenMeteoClient({http.Client? httpClient, this.baseUri, this.userAgent})
    : _httpClient = httpClient ?? http.Client(),
      _ownsClient = httpClient == null {
    checkBaseUri(baseUri, 'baseUri');
  }

  final http.Client _httpClient;
  final bool _ownsClient;

  /// Server used instead of the public Open-Meteo host, or `null` for the
  /// public one.
  final Uri? baseUri;

  /// `User-Agent` header sent with every request, or `null` for the default
  /// of the underlying [http.Client].
  final String? userAgent;

  /// Throws [ArgumentError] unless [uri] is `null` or an absolute `http` or
  /// `https` URI with a host.
  static void checkBaseUri(Uri? uri, String name) {
    if (uri == null) return;
    if ((uri.scheme != 'http' && uri.scheme != 'https') || uri.host.isEmpty) {
      throw ArgumentError.value(
        uri,
        name,
        'Must be an absolute http or https URI, e.g. http://localhost:8080',
      );
    }
  }

  /// Builds the request URI for an endpoint on [baseUri], or on the public
  /// [host] when [baseUri] is `null`. See [resolve].
  Uri endpoint(String host, String path, Map<String, String> query) =>
      resolve(baseUri, host, path, query);

  /// Builds the request URI for an endpoint.
  ///
  /// With no [server], requests the public [host] over https. Otherwise
  /// appends [path] to the server's path and merges [query] over its query
  /// parameters.
  static Uri resolve(
    Uri? server,
    String host,
    String path,
    Map<String, String> query,
  ) {
    if (server == null) return Uri.https(host, path, query);

    final prefix =
        server.path.endsWith('/')
            ? server.path.substring(0, server.path.length - 1)
            : server.path;
    return server
        .replace(
          path: '$prefix$path',
          queryParameters: {...server.queryParameters, ...query},
        )
        .removeFragment();
  }

  /// Closes the underlying [http.Client].
  ///
  /// A client passed to the constructor is left open — whoever created it owns
  /// its lifetime.
  void close() {
    if (_ownsClient) _httpClient.close();
  }

  /// Performs the request and decodes a JSON object.
  ///
  /// [onError] builds the exception for every failure mode so each endpoint can
  /// report its own type.
  Future<Map<String, dynamic>> getJson(
    Uri uri, {
    required Exception Function(String reason) onError,
  }) async {
    final http.Response response;
    try {
      response = await _httpClient.get(
        uri,
        headers: {if (userAgent case final agent?) 'User-Agent': agent},
      );
    } on Object catch (error) {
      throw onError('$error');
    }

    if (response.statusCode != 200) throw onError(reasonOf(response.body));

    final Object? decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException catch (error) {
      throw onError(error.message);
    }

    if (decoded is! Map<String, dynamic>) {
      throw onError('Expected a JSON object, got ${decoded.runtimeType}');
    }
    return decoded;
  }

  /// Pulls Open-Meteo's `reason` out of an error body, falling back to the raw
  /// body when it is not the documented error shape.
  static String reasonOf(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map && decoded['reason'] is String) {
        return decoded['reason'] as String;
      }
    } on FormatException {
      // Not JSON; fall through to the raw body.
    }
    return body;
  }

  /// Formats a date as the ISO8601 calendar date the API expects.
  static String formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  /// Joins enum values into the comma separated list the API expects.
  static String joinValues(Iterable<ApiParam> values) =>
      values.map((e) => e.value).join(',');
}
