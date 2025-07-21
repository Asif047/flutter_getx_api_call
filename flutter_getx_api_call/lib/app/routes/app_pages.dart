import 'package:get/get.dart';
import '../modules/users/controllers/user_controller.dart';
import '../modules/users/views/user_list_view.dart';
import '../modules/users/views/user_detail_view.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.USER_LIST;

  static final routes = [
    GetPage(
      name: Routes.USER_LIST,
      page: () => UserListView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<UserController>(() => UserController(Get.find()));
      }),
    ),
    GetPage(
      name: Routes.USER_DETAIL,
      page: () => UserDetailView(),
    ),
  ];
}