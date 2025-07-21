import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';

class ApiProvider extends GetxService {
  late http.Client _client;

  @override
  void onInit() {
    _client = http.Client();
    super.onInit();
  }

  @override
  void onClose() {
    _client.close();
    super.onClose();
  }

  Future<Response> get(String endpoint) async {
    try {
      final response = await _client.get(
        Uri.parse('${ApiConstants.baseUrl}$endpoint'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(ApiConstants.connectTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw Exception('No Internet connection');
    } catch (e) {
      throw Exception('Error occurred: $e');
    }
  }

  Response _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return Response(
          statusCode: response.statusCode,
          body: json.decode(response.body),
        );
      case 400:
        throw Exception('Bad request');
      case 401:
        throw Exception('Unauthorized');
      case 403:
        throw Exception('Forbidden');
      case 404:
        throw Exception('Not found');
      case 500:
        throw Exception('Internal server error');
      default:
        throw Exception('Error occurred with status code: ${response.statusCode}');
    }
  }
}