import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:telepacs/util/auth.dart';
import 'package:telepacs/util/config.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Config().baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static void setupInterceptors(BuildContext context) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException e, ErrorInterceptorHandler handler) {
          print(
            'API Error: ${e.response?.statusCode} - ${e.message}',
          ); // Debug logging
          if (e.response?.statusCode == 401) {
            print('API: Token invalid/expired, logging out'); // Debug logging
            Auth.logout(context);
            return;
          }
          handler.next(e);
        },
      ),
    );
  }

  static Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final headers = await Auth.getHeaders();
    final fullUrl = '${Config().baseUrl}$path';
    print('API GET Request: $fullUrl');
    print('Headers: $headers');
    if (queryParameters != null) {
      print('Query Parameters: $queryParameters');
    }
    final response = await _dio.get(
      path,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    );
    print('Response Status: ${response.statusCode}');
    return response;
  }

  static Future<Response> post(String path, Map<String, dynamic> data) async {
    final headers = await Auth.getHeaders();
    return _dio.post(
      path,
      data: data,
      options: Options(headers: headers),
    );
  }

  // Specific API methods for medical data
  static Future<Response> getStudies({int page = 1, int perPage = 20}) async {
    return get(
      '/api/studies',
      queryParameters: {'page': page, 'per_page': perPage},
    );
  }

  static Future<Response> getSeries({int page = 1, int perPage = 20}) async {
    return get(
      '/api/series',
      queryParameters: {'page': page, 'per_page': perPage},
    );
  }

  static Future<Response> getInstances({int page = 1, int perPage = 20}) async {
    return get(
      '/api/instances',
      queryParameters: {'page': page, 'per_page': perPage},
    );
  }
}
