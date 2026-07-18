import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../errors/exceptions.dart';

/// HTTP Client using dart:http for StayAI API calls
class HttpApiClient {
  static final HttpApiClient _instance = HttpApiClient._internal();
  factory HttpApiClient() => _instance;
  HttpApiClient._internal();

  final Logger _logger = Logger();
  final Duration _timeout = const Duration(milliseconds: AppConstants.connectTimeout);

  /// Get auth token from shared prefs
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.prefAuthToken);
  }

  /// Build headers with auth token
  Future<Map<String, String>> _buildHeaders({bool requiresAuth = true}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (requiresAuth) {
      final token = await _getToken();
      if (token != null) headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  /// Handle response and throw exceptions on error
  dynamic _handleResponse(http.Response response) {
    _logger.d('RESPONSE [${response.statusCode}] ${response.request?.url}');
    final body = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return body;
    }
    final message = body['message'] ?? 'Server error';
    switch (response.statusCode) {
      case 401:
        throw UnauthorizedException(message: message);
      case 404:
        throw NotFoundException(message: message);
      case 422:
        throw ValidationException(message: message);
      default:
        throw ServerException(message: message, statusCode: response.statusCode);
    }
  }

  /// GET request
  Future<dynamic> get(
    String path, {
    Map<String, String>? queryParams,
    bool requiresAuth = true,
  }) async {
    try {
      var uri = Uri.parse('${AppConstants.baseUrl}$path');
      if (queryParams != null) uri = uri.replace(queryParameters: queryParams);
      _logger.d('GET $uri');
      final response = await http
          .get(uri, headers: await _buildHeaders(requiresAuth: requiresAuth))
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on HttpException catch (e) {
      throw ServerException(message: e.message);
    }
  }

  /// POST request
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool requiresAuth = true,
  }) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}$path');
      _logger.d('POST $uri');
      final response = await http
          .post(
            uri,
            headers: await _buildHeaders(requiresAuth: requiresAuth),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on HttpException catch (e) {
      throw ServerException(message: e.message);
    }
  }

  /// PUT request
  Future<dynamic> put(
    String path, {
    Map<String, dynamic>? body,
    bool requiresAuth = true,
  }) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}$path');
      _logger.d('PUT $uri');
      final response = await http
          .put(
            uri,
            headers: await _buildHeaders(requiresAuth: requiresAuth),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on HttpException catch (e) {
      throw ServerException(message: e.message);
    }
  }

  /// PATCH request
  Future<dynamic> patch(
    String path, {
    Map<String, dynamic>? body,
    bool requiresAuth = true,
  }) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}$path');
      _logger.d('PATCH $uri');
      final response = await http
          .patch(
            uri,
            headers: await _buildHeaders(requiresAuth: requiresAuth),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on HttpException catch (e) {
      throw ServerException(message: e.message);
    }
  }

  /// DELETE request
  Future<dynamic> delete(
    String path, {
    bool requiresAuth = true,
  }) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}$path');
      _logger.d('DELETE $uri');
      final response = await http
          .delete(uri, headers: await _buildHeaders(requiresAuth: requiresAuth))
          .timeout(_timeout);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    } on HttpException catch (e) {
      throw ServerException(message: e.message);
    }
  }

  /// Multipart upload
  Future<dynamic> uploadFile(
    String path,
    File file,
    String fieldName, {
    Map<String, String>? fields,
  }) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}$path');
      final request = http.MultipartRequest('POST', uri);
      request.headers.addAll(await _buildHeaders());
      request.files.add(await http.MultipartFile.fromPath(fieldName, file.path));
      if (fields != null) request.fields.addAll(fields);
      final streamedResponse = await request.send().timeout(_timeout);
      final response = await http.Response.fromStream(streamedResponse);
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkException();
    }
  }
}
