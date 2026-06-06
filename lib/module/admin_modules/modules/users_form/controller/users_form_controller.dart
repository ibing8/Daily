import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/privileges_req.dart';
import 'package:daily_apps/model/request/roles_req.dart';
import 'package:daily_apps/model/request/teams_req.dart';
import 'package:daily_apps/model/request/users_req.dart';
import 'package:daily_apps/model/response/teams.dart';

class UsersFormController extends State<UsersFormView> {
  static late UsersFormController instance;
  late UsersFormView view;

  @override
  void initState() {
    super.initState();
    dropdown = widget.dropdownList;
    teams = widget.teamsList;
    roles = widget.rolesList;
    privileges = widget.privilegesList;
    if (isEditMode) {
      users = new UsersReq();
      users?.username = widget.item!.username;
      users?.name = widget.item!.name;
      users?.noHp = widget.item!.noHp;
      users?.email = widget.item!.email;
      users?.teams = widget.item!.teams != null
          ? TeamsReq(
              teamId: widget.item!.teams?.teamId,
              teamName: widget.item!.teams?.teamName,
              teamDescription: widget.item!.teams?.teamDescription,
            )
          : null;
      users?.roles = widget.item!.roles!.map((role) {
        return RolesReq(
          roleId: role.roleId,
          roleName: role.roleName,
          description: role.description,
        );
      }).toList();
      users?.privileges = widget.item!.privileges!.map((privileges) {
        return PrivilegesReq(
          idPrivileges: privileges.idPrivileges,
          accessName: privileges.accessName,
          description: privileges.description,
        );
      }).toList();
      if (users?.teams != null)
        getOneData =
            dropdown!.where((key) => key.value == users?.teams?.teamId).first;

      if (users?.roles != null) {
        for (final role in users!.roles!) {
          checkedRolesValues?.add({
            "label": role.roleName,
            "value": role.roleId,
            "description": role.description,
            "checked": true,
          });
        }
      }

      if (users?.privileges != null) {
        for (final pri in users!.privileges!) {
          checkedPrivilegesValues?.add({
            "label": pri.accessName,
            "value": pri.idPrivileges,
            "description": pri.description,
            "checked": true,
          });
        }
      }
    }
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

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool get isEditMode => widget.item != null;
  UsersReq? users;
  List<Teams>? teams;
  List<Map<String, dynamic>>? roles;
  List<Map<String, dynamic>>? privileges;
  List<DropdownModel>? dropdown;
  DropdownModel? getOneData;
  List<Map<String, dynamic>>? checkedRolesValues = [];
  List<Map<String, dynamic>>? checkedPrivilegesValues = [];

  doSave() async {
    bool isValid = formKey.currentState!.validate();
    if (!isValid) return;
    if (isEditMode)
      await UsersService().update(users!);
    else
      await UsersService().add(users!);
    setState(() {});
  }
}
