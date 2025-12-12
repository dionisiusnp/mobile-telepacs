import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:telepacs/util/auth.dart';
import 'package:telepacs/util/config.dart';

class ApiService {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: Config().baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  static void setupInterceptors(BuildContext context) {
    _dio.interceptors.add(InterceptorsWrapper(
      onError: (DioException e, ErrorInterceptorHandler handler) {
        if (e.response?.statusCode == 401) {
          Auth.logout(context);
          return;
        }
        handler.next(e);
      },
    ));
  }

  static Future<Response> post(String path, Map<String, dynamic> data) async {
    final headers = await Auth.getHeaders();
    return _dio.post(path, data: data, options: Options(headers: headers));
  }
}
