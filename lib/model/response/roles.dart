class Roles {
  int? roleId;
  String? roleName;
  String? description;

  Roles({this.roleId, this.roleName, this.description});

  factory Roles.fromJson(Map<String, dynamic> json) {
    return Roles(
      roleId: json['roleId'] as int?,
      roleName: json['roleName'] as String?,
      description: json['description'] as String?,
    );
  }
}