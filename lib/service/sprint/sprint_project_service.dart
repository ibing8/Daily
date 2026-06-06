import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/sprint_project_req.dart';
import 'package:daily_apps/model/response/sprint_project.dart';

class SprintProjectService {
  Future<List<SprintProject>> getAll() async {
    try {
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/sprint/",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final List<dynamic> dataList = response.data['data'];
      final items = dataList.map((item) => SprintProject.fromJson(item)).toList();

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
        "${AppConfig.baseUrl}/api/sprint/${roleId}",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final items = SprintProject.fromJson(response.data['data']);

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

  Future<void> add(SprintProjectReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/sprint/add",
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

  Future<void> update(SprintProjectReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/sprint/update", // Replace with the actual endpoint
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

  Future<void> updateStatus(String id, String status) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/sprint/update/status?sprintId=${id}&status=${status}",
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

  Future<void> delete(String id) async {
    try {
      await Dio().delete(
        "${AppConfig.baseUrl}/api/sprint/$id", // Replace with the actual endpoint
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