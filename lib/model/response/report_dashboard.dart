import 'package:daily_apps/model/response/report_task_teams.dart';

class ReportDashboard {
  int? totalTasks;
  double? tTasksDoneTargetPercentage;
  double? tTasksFailedPercent;
  List<ReportTaskTeams>? tTasksTeams;

  ReportDashboard(
      {this.totalTasks,
      this.tTasksDoneTargetPercentage,
      this.tTasksFailedPercent,
      this.tTasksTeams});

  factory ReportDashboard.fromJson(Map<String, dynamic> json) {
    return ReportDashboard(
        totalTasks: json['totalTasks'] as int?,
        tTasksDoneTargetPercentage:
            json['tTasksDoneTargetPercentage'] as double?,
        tTasksFailedPercent: json['tTasksFailedPercent'] as double?,
        tTasksTeams: (json['tTasksTeams'] as List<dynamic>?)
            ?.map((e) => ReportTaskTeams.fromJson(e as Map<String, dynamic>))
            .toList());
  }
}
