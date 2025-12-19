import 'package:dio/dio.dart';
import 'package:personal_notes_app/Feature/Sign%20in/model/user_model.dart';

class UserService {
  final Dio _dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com"));

  Future<UserModel?> registerUser(UserModel user) async {
    try {
      final response = await _dio.post(
        "/users/add",
        data: user.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return UserModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      print("Error registering user: $e");
      return null;
    }
  }

  Future<List<UserModel>> getUsers() async {
    try {
      final response = await _dio.get("/users");
      if (response.statusCode == 200) {
        List users = response.data['users'];
        return users.map((e) => UserModel.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e) {
      print("Error fetching users: $e");
      return [];
    }
  }
}
