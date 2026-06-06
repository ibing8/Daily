import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/report_kpi.dart';

class ReportKpiService {
  Future<Object> getReportKpi() async {
    try {
      final response = await Dio().get(
        "${AppConfig.baseUrl}/api/reports/get/kpi",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AuthService.token}",
          },
        ),
      );

      final items = ReportKpi.fromJson(response.data['data']);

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