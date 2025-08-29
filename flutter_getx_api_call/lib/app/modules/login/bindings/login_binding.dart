import 'package:flutter_getx_api_call/app/data/providers/api_provider.dart';
import 'package:flutter_getx_api_call/app/data/repositories/login_repository.dart';
import 'package:flutter_getx_api_call/app/modules/login/controllers/login_controller.dart';
import 'package:get/get.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(
      () => LoginController(
        LoginRepository(
          ApiProvider(
            Get.find(),
          ),
        ),
      ),
    );
  }
}
