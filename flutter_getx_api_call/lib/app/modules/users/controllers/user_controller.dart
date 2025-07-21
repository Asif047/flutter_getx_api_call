
import 'package:flutter_getx_api_call/app/data/models/user_model.dart';
import 'package:flutter_getx_api_call/app/data/repositories/user_repository.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final UserRepository _userRepository;

  UserController(this._userRepository);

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
    isLoading.value = true;
    final result = await _userRepository.getUsers();
    result.fold(
      (error) {
        errorMessage.value = error.message;
        Get.snackbar('Error', error.message);
      },
      (userList) => users.assignAll(userList),
    );
    isLoading.value = false;
  }

  Future<void> fetchUserById(int id) async {
    isLoading.value = true;
    final result = await _userRepository.getUserById(id);
    result.fold(
      (error) {
        errorMessage.value = error.message;
        Get.snackbar('Error', error.message);
      },
      (user) => selectedUser.value = user,
    );
    isLoading.value = false;
  }

  void selectUser(User user) {
    selectedUser.value = user;
  }

  void refreshUsers() {
    fetchUsers();
  }
}
