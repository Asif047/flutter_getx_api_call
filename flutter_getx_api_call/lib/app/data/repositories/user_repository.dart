
import 'package:dartz/dartz.dart';
import 'package:flutter_getx_api_call/app/core/constants/api_constants.dart';
import 'package:flutter_getx_api_call/app/data/models/response/error_response.dart';
import 'package:flutter_getx_api_call/app/data/models/user_model.dart';
import 'package:flutter_getx_api_call/app/data/providers/api_provider.dart';

class UserRepository {
  final ApiProvider _apiProvider;

  UserRepository(this._apiProvider);

  Future<Either<ErrorResponse, List<User>>> getUsers() async {
    final response = await _apiProvider.get("https://jsonplaceholder.typicode.com${ApiConstants.users}");

    return response.fold(
      (error) => Left(error),
      (apiResponse) {
        final users = (apiResponse.data as List)
            .map((user) => User.fromJson(user))
            .toList();
        return Right(users);
      },
    );
  }

  Future<Either<ErrorResponse, User>> getUserById(int id) async {
    final response = await _apiProvider.get('${ApiConstants.users}/$id');

    return response.fold(
      (error) => Left(error),
      (apiResponse) => Right(User.fromJson(apiResponse.data)),
    );
  }
}
