import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/report_dashboard.dart';
import 'package:daily_apps/model/response/users.dart';

class ReportDashboardService {
  Future<Object> getReportDashboard() async {
    try {
      Users users = await UsersService().getUser(AuthService.usernames!);
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/reports/get?teamId=${users.teams?.teamId}",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final items = ReportDashboard.fromJson(response.data['data']);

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
}