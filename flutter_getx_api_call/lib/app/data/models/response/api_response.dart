
import 'package:flutter_getx_api_call/app/data/models/response/error_response.dart';

class ApiResponse<T> {
  final T? data;
  final ErrorResponse? error;

  ApiResponse({this.data, this.error});

  bool get hasData => data != null;
  bool get hasError => error != null;
}
