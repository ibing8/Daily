import 'package:daily_apps/model/response/privileges.dart';
import 'package:daily_apps/model/response/roles.dart';
import 'package:daily_apps/model/response/teams.dart';

class Users {
  String? username;
  String? name;
  String? email;
  String? noHp;
  int? status;
  bool? enabled;
  Teams? teams;
  List<Roles>? roles;
  List<Privileges>? privileges;

  Users({
    this.username,
    this.name,
    this.email,
    this.noHp,
    this.status,
    this.enabled,
    this.teams,
    this.roles,
    this.privileges,
  });

  // Factory method to create a Users instance from a map
  factory Users.fromJson(Map<String, dynamic> json) {
    final teamsJson = json['teams'];
    final teams = teamsJson != null ? Teams.fromJson(teamsJson) : null;
    return Users(
      username: json['username'],
      name: json['name'],
      email: json['email'],
      noHp: json['noHp'],
      status: json['status'],
      enabled: json['enabled'],
      teams: teams,
      roles: (json['roles'] as List<dynamic>)
          .map((role) => Roles.fromJson(role))
          .toList(),
      privileges: (json['privileges'] as List<dynamic>)
          .map((privilege) => Privileges.fromJson(privilege))
          .toList(),
    );
  }
}
