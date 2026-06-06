class ReportKpiUser {
  double? totalTaskDone;
  int? totalTask;

  ReportKpiUser({this.totalTask, this.totalTaskDone});

  factory ReportKpiUser.fromJson(Map<String, dynamic> json) {
    return ReportKpiUser(
      totalTaskDone: json['totalTaskDone'] as double?,
      totalTask: json['totalTask'] as int?,
    );
  }
}