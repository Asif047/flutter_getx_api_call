
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_getx_api_call/app/data/models/response/api_response.dart';
import 'package:flutter_getx_api_call/app/data/models/response/error_response.dart';
import 'package:flutter_getx_api_call/app/data/providers/dio_client.dart';

class ApiProvider {
  final DioClient _dioClient;

  ApiProvider(this._dioClient);

  Future<Either<ErrorResponse, ApiResponse>> get(String endpoint) async {
    try {
      final response = await _dioClient.dio.get(endpoint);
      return Right(ApiResponse(data: response.data));
    } on DioException catch (e) {
      return Left(
        ErrorResponse(
          statusCode: e.response?.statusCode,
          message: e.message ?? 'Unknown error',
        ),
      );
    }
  }

  Future<Either<ErrorResponse, ApiResponse>> post(String endpoint, dynamic data) async {
    try {
      final response = await _dioClient.dio.post(endpoint, data: data);
      return Right(ApiResponse(data: response.data));
    } on DioException catch (e) {
      return Left(
        ErrorResponse(
          statusCode: e.response?.statusCode,
          message: e.message ?? 'Unknown error',
        ),
      );
    }
  }
}
