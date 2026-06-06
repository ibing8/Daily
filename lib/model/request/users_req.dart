import 'package:daily_apps/model/request/privileges_req.dart';
import 'package:daily_apps/model/request/roles_req.dart';
import 'package:daily_apps/model/request/teams_req.dart';

class UsersReq {
  String? username;
  String? name;
  String? email;
  String? noHp;
  String? password;
  TeamsReq? teams;
  List<RolesReq>? roles;
  List<PrivilegesReq>? privileges;

  UsersReq({
    this.username,
    this.name,
    this.email,
    this.noHp,
    this.password,
    this.teams,
    this.roles,
    this.privileges,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'username': username,
      'name': name,
      'email': email,
      'noHp': noHp,
      'password': password,
      'teamId': teams?.teamId,
      'roles': roles?.map((role) => role.toJson()).toList(),
      'privileges': privileges?.map((privilege) => privilege.toJson()).toList(),
    };
    return data;
  }

  Map<String, dynamic> toJsonRegister() {
    final Map<String, dynamic> data = {
      'username': username,
      'name': name,
      'email': email,
      'noHp': noHp,
      'password': password,
    };
    return data;
  }
}