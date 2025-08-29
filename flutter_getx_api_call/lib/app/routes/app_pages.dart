import 'package:flutter_getx_api_call/app/modules/login/bindings/login_binding.dart';
import 'package:flutter_getx_api_call/app/modules/login/views/login_view.dart';
import 'package:get/get.dart';
import '../modules/users/controllers/user_controller.dart';
import '../modules/users/views/user_list_view.dart';
import '../modules/users/views/user_detail_view.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: Routes.USER_LIST,
      page: () => const UserListView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<UserController>(() => UserController(Get.find()));
      }),
    ),
    GetPage(
      name: Routes.USER_DETAIL,
      page: () => const UserDetailView(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
  ];
}