import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/privileges_req.dart';
import 'package:daily_apps/model/response/privileges.dart';

class PrivilegesService {
  Future<List<Privileges>> getAll() async {
    try {
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/privileges/",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final List<dynamic> dataList = response.data;
      final items = dataList.map((item) => Privileges.fromJson(item)).toList();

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

  Future getPrivileges(int idPrivileges) async {
    try {
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/privileges/${idPrivileges}",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final items = Privileges.fromJson(response.data);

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

  Future<void> add(PrivilegesReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/privileges/add",
        data: request
            .toJson(), // Assuming you have a toJson method in your Privileges model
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

  Future<void> update(PrivilegesReq request) async {
    try {
      await Dio().post(
        "${AppConfig.baseUrl}/api/privileges/update", // Replace with the actual endpoint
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

  Future<void> delete(int idPrivileges) async {
    try {
      await Dio().delete(
        "${AppConfig.baseUrl}/api/privileges/$idPrivileges", // Replace with the actual endpoint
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
