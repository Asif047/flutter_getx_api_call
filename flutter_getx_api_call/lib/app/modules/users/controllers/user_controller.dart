import 'package:get/get.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/user_repository.dart';

class UserController extends GetxController {
  final UserRepository _userRepository = Get.find<UserRepository>();

  final RxList<User> users = <User>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rx<User?> selectedUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final userList = await _userRepository.getUsers();
      users.assignAll(userList);
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUserById(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await _userRepository.getUserById(id);
      selectedUser.value = user;
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void selectUser(User user) {
    selectedUser.value = user;
  }

  void refreshUsers() {
    fetchUsers();
  }
}