import 'package:daily_apps/model/response/sprint_task.dart';

class SprintBacklog {
  String? eventId;
  String? eventName;
  String? eventDescription;
  String? startDate;
  String? endDate;
  String? eventStatus;
  String? sprintId;
  List<SprintTask>? eventsDetails;

  SprintBacklog({
    this.eventId,
    this.eventName,
    this.eventDescription,
    this.startDate,
    this.endDate,
    this.eventStatus,
    this.sprintId,
    this.eventsDetails,
  });

  factory SprintBacklog.fromJson(Map<String, dynamic> json) {
    return SprintBacklog(
      eventId: json['eventId'] as String?,
      eventName: json['eventName'] as String?,
      eventDescription: json['eventDescription'] as String?,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      eventStatus: json['eventStatus'] as String?,
      sprintId: json['sprintId'] as String?,
      eventsDetails: (json['eventsDetails'] as List<dynamic>?)
          ?.map((e) => SprintTask.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
