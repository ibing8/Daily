class ReportTaskTeams {
  String? status;
  int? status_total;

  ReportTaskTeams({this.status_total, this.status});

  factory ReportTaskTeams.fromJson(Map<String, dynamic> json) {
    return ReportTaskTeams(
      status: json['status'] as String?,
      status_total: json['status_total'] as int?,
    );
  }
}