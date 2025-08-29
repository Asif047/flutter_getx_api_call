import 'package:flutter/material.dart';
import 'package:flutter_getx_api_call/app/data/models/request/login_request.dart';
import 'package:flutter_getx_api_call/app/data/repositories/login_repository.dart';
import 'package:flutter_getx_api_call/app/routes/app_routes.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final LoginRepository _loginRepository;

  LoginController(this._loginRepository);

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final isError = false.obs;
  final errorMessage = ''.obs;

  Future<void> login() async {
    isLoading.value = true;
    isError.value = false;
    errorMessage.value = '';

    final loginRequest = LoginRequest(
      username: usernameController.text,
      password: passwordController.text,
    );

    final either = await _loginRepository.login(loginRequest);

    either.fold(
      (error) {
        isError.value = true;
        isLoading.value = false;
        errorMessage.value = error.message;
      },
      (response) {
        Get.offAllNamed(Routes.USER_LIST);
      },
    );

    isLoading.value = false;
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
