import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/roles_req.dart';
import 'package:daily_apps/model/response/roles.dart';

class RolesService {
  Future<List<Roles>> getAll() async {
    try {
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/roles/",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final List<dynamic> dataList = response.data;
      final items = dataList.map((item) => Roles.fromJson(item)).toList();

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

  Future getRoles(int roleId) async {
    try {
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/roles/${roleId}",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final items = Roles.fromJson(response.data['data']);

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

  Future<void> add(RolesReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/roles/add",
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

  Future<void> update(RolesReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/roles/update", // Replace with the actual endpoint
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

  Future<void> delete(int roleId) async {
    try {
      await Dio().delete(
        "${AppConfig.baseUrl}/api/roles/$roleId", // Replace with the actual endpoint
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
