class SprintBacklogReq {
  String? eventId;
  String? eventName;
  String? eventDescription;
  String? startDate;
  String? endDate;
  String? eventStatus;
  String? sprintId;

  SprintBacklogReq({
    this.eventId,
    this.eventName,
    this.eventDescription,
    this.startDate,
    this.endDate,
    this.eventStatus,
    this.sprintId,
  });

  Map<String, dynamic> toJson() {
    return {
      'eventId': eventId,
      'eventName': eventName,
      'eventDescription': eventDescription,
      'startDate': startDate,
      'endDate': endDate,
      'eventStatus': eventStatus,
      'sprintId': sprintId,
    };
  }
}