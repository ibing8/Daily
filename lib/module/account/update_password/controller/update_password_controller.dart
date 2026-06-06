import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/privileges_req.dart';
import 'package:daily_apps/model/request/roles_req.dart';
import 'package:daily_apps/model/request/teams_req.dart';
import 'package:daily_apps/model/request/users_req.dart';
import '../view/update_password_view.dart';

class UpdatePasswordController extends State<UpdatePasswordView> {
  static late UpdatePasswordController instance;
  late UpdatePasswordView view;

  @override
  void initState() {
    super.initState();
    users = new UsersReq();
    users?.username = widget.item!.username;
    users?.name = widget.item!.name;
    users?.noHp = widget.item!.noHp;
    users?.email = widget.item!.email;
    users?.teams = TeamsReq(
      teamId: widget.item!.teams?.teamId,
      teamName: widget.item!.teams?.teamName,
      teamDescription: widget.item!.teams?.teamDescription,
    );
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
    instance = this;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.build(context, this);

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  UsersReq? users;

  doSave() async {
    print(users?.toJson());
    bool isValid = formKey.currentState!.validate();
    if (!isValid) return;
    // await UsersService().update(users!);
    // setState(() {});
  }
}
