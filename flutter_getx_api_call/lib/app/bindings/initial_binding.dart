
import 'package:flutter_getx_api_call/app/data/providers/dio_client.dart';
import 'package:flutter_getx_api_call/app/data/repositories/user_repository.dart';
import 'package:flutter_getx_api_call/app/modules/users/controllers/user_controller.dart';
import 'package:get/get.dart';
import '../data/providers/api_provider.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DioClient>(() => DioClient());
    Get.lazyPut<ApiProvider>(() => ApiProvider(Get.find()));
    Get.lazyPut<UserRepository>(() => UserRepository(Get.find()));
    Get.lazyPut<UserController>(() => UserController(Get.find()));
  }
}
