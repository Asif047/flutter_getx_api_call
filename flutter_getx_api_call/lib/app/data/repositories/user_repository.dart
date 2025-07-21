import 'package:get/get.dart';
import '../models/user_model.dart';
import '../providers/api_provider.dart';
import '../../core/constants/api_constants.dart';

class UserRepository {
  final ApiProvider apiProvider;

  UserRepository(this.apiProvider);

  Future<List<User>> getUsers() async {
    try {
      final response = await apiProvider.get(ApiConstants.users);

      if (response.statusCode == 200) {
        List<dynamic> data = response.body;
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e) {
      throw Exception('Error fetching users: $e');
    }
  }

  Future<User> getUserById(int id) async {
    try {
      final response = await apiProvider.get('${ApiConstants.users}/$id');

      if (response.statusCode == 200) {
        return User.fromJson(response.body);
      } else {
        throw Exception('Failed to load user');
      }
    } catch (e) {
      throw Exception('Error fetching user: $e');
    }
  }
}