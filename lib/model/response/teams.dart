class Teams {
  int? teamId;
  String? teamName;
  String? teamDescription;

  Teams({this.teamId, this.teamName, this.teamDescription});

  factory Teams.fromJson(Map<String, dynamic> json) {
    return Teams(
      teamId: json['teamId'] as int?,
      teamName: json['teamName'] as String?,
      teamDescription: json['teamDescription'] as String?,
    );
  }
}