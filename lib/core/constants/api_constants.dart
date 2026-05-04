class ApiConstants {
  static const String baseUrl = 'https://api.jamendo.com/v3.0';
  static const String clientId = '41ab7199';
  static const String format = 'json';

  /// Membuat URL query dasar dengan client_id dan format
  static String buildUrl(String endpoint, Map<String, String> params) {
    final queryParams = {
      'client_id': clientId,
      'format': format,
      ...params,
    };
    final uri = Uri.parse('$baseUrl/$endpoint').replace(queryParameters: queryParams);
    return uri.toString();
  }
}
