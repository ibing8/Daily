class SprintTask {
  String? eventDetId;
  String? eventDetName;
  String? eventDetDescription;
  String? startDate;
  String? endDate;
  String? eventDetStatus;
  String? storyPoint;
  String? target;
  String? eventId;

  SprintTask({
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

  factory SprintTask.fromJson(Map<String, dynamic> json) {
    return SprintTask(
      eventDetId: json['eventDetId'] as String?,
      eventDetName: json['eventDetName'] as String?,
      eventDetDescription: json['eventDetDescription'] as String?,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      eventDetStatus: json['eventDetStatus'] as String?,
      storyPoint: json['storyPoint'] as String?,
      target: json['target'] as String?,
      eventId: json['eventId'] as String,
    );
  }
}