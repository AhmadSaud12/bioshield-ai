import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = 'http://localhost:8000';

  final http.Client _client;
  String? _authToken;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  void setAuthToken(String token) {
    _authToken = token;
  }

  void clearAuth() {
    _authToken = null;
  }

  Future<http.Response> get(String path, {Map<String, String>? queryParams}) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: queryParams);
    final request = http.Request('GET', uri);
    _applyAuthHeaders(request.headers);
    final streamed = await _client.send(request);
    return http.Response.fromStream(streamed);
  }

  Future<http.Response> post(String path, Map<String, dynamic> body) async {
    final uri = Uri.parse('$baseUrl$path');
    final request = http.Request('POST', uri);
    request.headers['Content-Type'] = 'application/json';
    _applyAuthHeaders(request.headers);
    request.body = jsonEncode(body);
    final streamed = await _client.send(request);
    return http.Response.fromStream(streamed);
  }

  Future<http.Response> put(String path, Map<String, dynamic> body) async {
    final uri = Uri.parse('$baseUrl$path');
    final request = http.Request('PUT', uri);
    request.headers['Content-Type'] = 'application/json';
    _applyAuthHeaders(request.headers);
    request.body = jsonEncode(body);
    final streamed = await _client.send(request);
    return http.Response.fromStream(streamed);
  }

  Future<http.Response> delete(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final request = http.Request('DELETE', uri);
    _applyAuthHeaders(request.headers);
    final streamed = await _client.send(request);
    return http.Response.fromStream(streamed);
  }

  void _applyAuthHeaders(Map<String, String> headers) {
    if (_authToken != null) {
      headers['Authorization'] = 'Bearer $_authToken';
    }
  }
}
