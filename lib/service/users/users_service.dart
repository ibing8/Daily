import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/users_req.dart';
import 'package:daily_apps/model/response/users.dart';

class UsersService {
  Future<List<Users>> getAll() async {
    try {
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/users/",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final List<dynamic> dataList = response.data;
      final items = dataList.map((item) => Users.fromJson(item)).toList();

      return items;
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      }
      return []; // Return an empty list or handle the error as needed
    }
  }

  Future getUser(String username) async {
    try {
      final response = await Dio().post(
        "${AppConfig.baseUrl}/api/users/",
        queryParameters: {"username": username},
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final items = Users.fromJson(response.data['data']);

      return items;
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      }
      return null; // Return an empty list or handle the error as needed
    }
  }

  Future<void> add(UsersReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/users/add",
        data: request
            .toJson(), // Assuming you have a toJson method in your Users model
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );
      // Handle success (e.g., show a success message)
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      }
    }
  }

  Future<void> register(UsersReq request) async {
    try {
      final response = await Dio().post(
        "${AppConfig.baseUrl}/api/users/register",
        data: request
            .toJsonRegister(), // Assuming you have a toJson method in your Users model
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );
      // Handle success (e.g., show a success message)
      if (response.data["responseCode"] == "16")
        await showInfoDialog(response.data["responseDesc"]);
      if (response.data["responseCode"] == "00") Get.offAll(LoginView());
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      }
    }
  }

  Future<void> update(UsersReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/users/update", // Replace with the actual endpoint
        data: request.toJson(),
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );
      // Handle success (e.g., show a success message)
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      }
    }
  }

  Future<void> delete(String userId) async {
    try {
      await Dio().delete(
        "${AppConfig.baseUrl}/api/users/$userId", // Replace with the actual endpoint
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );
      // Handle success (e.g., show a success message)
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      }
    }
  }
}
