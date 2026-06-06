class TeamsReq {
  int? teamId;
  String? teamName;
  String? teamDescription;

  TeamsReq({
    this.teamId,
    this.teamName,
    this.teamDescription,
  });

  Map<String, dynamic> toJson() {
    return {
      'teamId': teamId,
      'teamName': teamName,
      'teamDescription': teamDescription,
    };
  }
}