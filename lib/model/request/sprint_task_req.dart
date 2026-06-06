class SprintTaskReq {
  String? eventDetId;
  String? eventDetName;
  String? eventDetDescription;
  String? startDate;
  String? endDate;
  String? eventDetStatus;
  String? storyPoint;
  String? target;
  String? eventId;

  SprintTaskReq({
    this.eventDetId,
    this.eventDetName,
    this.eventDetDescription,
    this.startDate,
    this.endDate,
    this.eventDetStatus,
    this.storyPoint,
    this.target,
    this.eventId,
  });

  Map<String, dynamic> toJson() {
    return {
      'eventDetId': eventDetId,
      'eventDetName': eventDetName,
      'eventDetDescription': eventDetDescription,
      'startDate': startDate,
      'endDate': endDate,
      'eventDetStatus': eventDetStatus,
      'storyPoint': storyPoint,
      'target': target,
      'eventId': eventId,
    };
  }
}