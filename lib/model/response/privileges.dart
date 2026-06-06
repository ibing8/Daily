class Privileges {
  int? idPrivileges;
  String? accessName;
  String? description;

  Privileges({this.idPrivileges, this.accessName, this.description});

  factory Privileges.fromJson(Map<String, dynamic> json) {
    return Privileges(
      idPrivileges: json['idPrivileges'] as int?,
      accessName: json['accessName'] as String?,
      description: json['description'] as String?,
    );
  }
}