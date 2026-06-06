class SprintProjectReq {
  String? sprintId;
  String? sprintName;
  String? sprintDescription;
  String? scope;
  String? startDate;
  String? endDate;
  String? status;
  String? teamId;

  SprintProjectReq({
    this.sprintId,
    this.sprintName,
    this.sprintDescription,
    this.scope,
    this.startDate,
    this.endDate,
    this.status,
    this.teamId,
  });

  Map<String, dynamic> toJson() {
    return {
      'sprintId': sprintId,
      'sprintName': sprintName,
      'sprintDescription': sprintDescription,
      'startDate': startDate,
      'endDate': endDate,
      'scope': scope,
      'statusSprint': status,
      'teamId': teamId,
    };
  }
}