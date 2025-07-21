import 'package:get/get.dart';
import '../data/providers/api_provider.dart';
import '../data/repositories/user_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Register API Provider
    Get.put<ApiProvider>(ApiProvider(), permanent: true);

    // Register Repository
    Get.put<UserRepository>(UserRepository(Get.find<ApiProvider>()), permanent: true);
  }
}