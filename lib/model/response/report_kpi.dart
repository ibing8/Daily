import 'package:daily_apps/model/response/report_kpi_user.dart';

class ReportKpi {
  Map<String, ReportKpiUser>? dataUser;

  ReportKpi({this.dataUser});

  factory ReportKpi.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? rawUserData = json['dataUser'];
    final Map<String, ReportKpiUser> parsedUserData = {};

    if (rawUserData != null) {
      rawUserData.forEach((key, value) {
        final double totalTaskDone = value['totalTaskDone'] ?? 0.0;
        final double totalTaskDoneRounded = totalTaskDone;

        parsedUserData[key] = ReportKpiUser(
          totalTaskDone: totalTaskDoneRounded,
          totalTask: value['totalTask'] ?? 0,
        );
      });
    }

    return ReportKpi(dataUser: parsedUserData);
  }
}