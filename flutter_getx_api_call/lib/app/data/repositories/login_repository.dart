import 'package:dartz/dartz.dart';
import 'package:flutter_getx_api_call/app/core/constants/api_constants.dart';
import 'package:flutter_getx_api_call/app/data/models/request/login_request.dart';
import 'package:flutter_getx_api_call/app/data/models/response/error_response.dart';
import 'package:flutter_getx_api_call/app/data/models/response/login_response.dart';
import 'package:flutter_getx_api_call/app/data/providers/api_provider.dart';

class LoginRepository {
  final ApiProvider _apiProvider;

  LoginRepository(this._apiProvider);

  Future<Either<ErrorResponse, LoginResponse>> login(
      LoginRequest loginRequest) async {
    final either = await _apiProvider.post(
      ApiConstants.login,
      loginRequest.toJson(),
    );

    return either.fold(
      (error) => Left(error),
      (response) => Right(LoginResponse.fromJson(response.data)),
    );
  }
}
