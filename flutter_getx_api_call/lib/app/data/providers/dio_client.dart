
import 'package:dio/dio.dart';
import 'package:flutter_getx_api_call/app/core/constants/api_constants.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: Duration(milliseconds: ApiConstants.connectTimeout.inMilliseconds),
        receiveTimeout: Duration(milliseconds: ApiConstants.receiveTimeout.inMilliseconds),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
  }

  Dio get dio => _dio;
}
