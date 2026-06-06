class RolesReq {
  int? roleId;
  String? roleName;
  String? description;

  RolesReq({
    this.roleId,
    this.roleName,
    this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'roleId': roleId,
      'roleName': roleName,
      'description': description,
    };
  }
}