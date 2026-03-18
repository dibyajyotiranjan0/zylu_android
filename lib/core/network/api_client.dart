import 'dart:convert';
import 'package:http/http.dart' as http;
import '../error/exceptions.dart';

class ApiClient {
  final http.Client _client;

  ApiClient({required http.Client client}) : _client = client;

  Future<dynamic> get(String url, {Map<String, String>? headers}) async {
    final defaultHeaders = {'Content-Type': 'application/json'};
    if (headers != null) {
      defaultHeaders.addAll(headers);
    }

    final response = await _client.get(Uri.parse(url), headers: defaultHeaders);

    return _processResponse(response);
  }

  Future<dynamic> post(
    String url, {
    Map<String, String>? headers,
    dynamic body,
  }) async {
    // Keeping default headers null to allow Http to default map handling
    final response = await _client.post(
      Uri.parse(url),
      headers: headers, // Pass custom headers, if any
      body: body,
    );

    return _processResponse(response);
  }

  Future<dynamic> put(
    String url, {
    Map<String, String>? headers,
    dynamic body,
  }) async {
    final response = await _client.put(
      Uri.parse(url),
      headers: headers,
      body: body,
    );
    return _processResponse(response);
  }

  Future<dynamic> delete(String url, {Map<String, String>? headers}) async {
    final response = await _client.delete(Uri.parse(url), headers: headers);
    return _processResponse(response);
  }

  dynamic _processResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isNotEmpty) {
        return json.decode(response.body);
      }
      return null;
    } else {
      // In a real app we'd parse error messages mapping to specific exceptions
      throw ServerException();
    }
  }
}
