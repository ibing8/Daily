import 'package:daily_apps/model/response/sprint_backlog.dart';
import 'package:daily_apps/model/response/teams.dart';

class SprintProject {
  String? sprintId;
  String? sprintName;
  String? sprintDescription;
  String? scope;
  String? startDate;
  String? endDate;
  String? statusSprint;
  List<SprintBacklog>? events;
  Teams? teams;

  SprintProject({
    this.sprintId,
    this.sprintName,
    this.sprintDescription,
    this.scope,
    this.startDate,
    this.endDate,
    this.statusSprint,
    this.events,
    this.teams,
  });

  factory SprintProject.fromJson(Map<String, dynamic> json) {
    final teamsJson = json['teams'];
    final teams = teamsJson != null ? Teams.fromJson(teamsJson) : null;

    return SprintProject(
      sprintId: json['sprintId'] as String?,
      sprintName: json['sprintName'] as String?,
      sprintDescription: json['sprintDescription'] as String?,
      scope: json['scope'] as String?,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      statusSprint: json['statusSprint'] as String?,
      events: (json['events'] as List<dynamic>?)
          ?.map((e) => SprintBacklog.fromJson(e as Map<String, dynamic>))
          .toList(),
      teams: teams,
    );
  }
}