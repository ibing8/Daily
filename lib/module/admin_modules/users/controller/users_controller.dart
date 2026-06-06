import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/response/privileges.dart';
import 'package:daily_apps/model/response/roles.dart';
import 'package:daily_apps/model/response/teams.dart';
import 'package:daily_apps/model/response/users.dart';

class UsersController extends State<UsersView> {
  static late UsersController instance;
  late UsersView view;

  @override
  void initState() {
    super.initState();
    getAllUsers();
    getAllTeams();
    getAllRoles();
    getAllPrivileges();
    instance = this;
    WidgetsBinding.instance.addPostFrameCallback((_) => onReady());
  }

  void onReady() {}

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.build(context, this);

  List<Users> users = [];
  List<Teams> teams = [];
  List<Roles> roles = [];
  List<Privileges> privileges = [];
  List<Map<String, dynamic>> checkRolesItems = [];
  List<Map<String, dynamic>> checkPrivilegesItems = [];
  List<DropdownModel> dropdown = [];
  getAllUsers() async {
    users = await UsersService().getAll();
    setState(() {});
  }

  getAllTeams() async {
    teams = await TeamsService().getAll();
    teams.forEach((el) =>
        dropdown.add(DropdownModel(label: el.teamName, value: el.teamId)));

    setState(() {});
  }

  getAllRoles() async {
    roles = await RolesService().getAll();
    for (final role in roles) {
      checkRolesItems.add({
        "label": role.roleName,
        "value": role.roleId,
        "description": role.description,
        "checked": false,
      });
    }

    setState(() {});
  }

  getAllPrivileges() async {
    privileges = await PrivilegesService().getAll();
    for (final pri in privileges) {
      checkPrivilegesItems.add({
        "label": pri.accessName,
        "value": pri.idPrivileges,
        "description": pri.description,
        "checked": false,
      });
    }

    setState(() {});
  }

  deleteUsers(String username) async {
    await UsersService().delete(username);
    getAllUsers();
  }
}
