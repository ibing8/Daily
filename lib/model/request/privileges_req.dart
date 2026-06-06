class PrivilegesReq {
  int? idPrivileges;
  String? accessName;
  String? description;

  PrivilegesReq({
    this.idPrivileges,
    this.accessName,
    this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'idPrivileges': idPrivileges,
      'accessName': accessName,
      'description': description,
    };
  }
}