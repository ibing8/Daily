import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/privileges_req.dart';
import 'package:daily_apps/model/request/roles_req.dart';
import 'package:daily_apps/model/request/teams_req.dart';
import 'package:daily_apps/model/request/users_req.dart';
import 'package:daily_apps/model/response/teams.dart';
import 'package:daily_apps/model/response/users.dart';

class UsersFormView extends StatefulWidget {
  const UsersFormView(
      {Key? key,
      this.item,
      this.dropdownList,
      this.teamsList,
      this.rolesList,
      this.privilegesList})
      : super(key: key);

  final Users? item;
  final List<Teams>? teamsList;
  final List<DropdownModel>? dropdownList;
  final List<Map<String, dynamic>>? rolesList;
  final List<Map<String, dynamic>>? privilegesList;

  Widget build(context, UsersFormController controller) {
    controller.view = this;
    if (!controller.isEditMode) controller.users = new UsersReq();
    return Scaffold(
      appBar: AppBar(
        title: Text(!controller.isEditMode ? "Add Users" : "Edit Users"),
        actions: const [],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10.0),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(
                  height: 20.0,
                ),
                QTextField(
                  label: "Username",
                  validator: Validator.required,
                  enabled: !controller.isEditMode,
                  value: controller.users?.username,
                  onChanged: (value) {
                    controller.users?.username = value;
                  },
                ),
                QTextField(
                  label: "Name",
                  validator: Validator.required,
                  value: controller.users?.name,
                  onChanged: (value) {
                    controller.users?.name = value;
                  },
                ),
                QNumberField(
                  label: "No HP",
                  validator: Validator.required,
                  value: controller.users?.noHp,
                  onChanged: (value) {
                    controller.users?.noHp = value;
                  },
                ),
                QTextField(
                  label: "Email",
                  validator: Validator.email,
                  suffixIcon: Icons.email,
                  value: controller.users?.email,
                  onChanged: (value) {
                    controller.users?.email = value;
                  },
                ),
                QDropdownField(
                  label: "Teams",
                  validator: Validator.required,
                  items: controller.dropdown!.toList(),
                  value: controller.getOneData?.value ?? null,
                  onChanged: (value, label) {
                    Teams? team = controller.teams!
                        .where((element) => element.teamId == value)
                        .firstOrNull;
                    if (team != null)
                      controller.users?.teams = TeamsReq(
                          teamId: team.teamId,
                          teamName: team.teamName,
                          teamDescription: team.teamDescription);
                  },
                ),
                QCheckField(
                  label: "Roles",
                  validator: Validator.atLeastOneItem,
                  items: controller.roles ?? [],
                  value: controller.checkedRolesValues,
                  onChanged: (values, ids) {
                    controller.users?.roles = values.map((data) {
                      return RolesReq(
                        roleId: data['value'] as int?,
                        roleName: data['label'] as String?,
                        description: data['description'] as String?,
                      );
                    }).toList();
                  },
                ),
                QCheckField(
                  label: "Access",
                  validator: Validator.atLeastOneItem,
                  items: controller.privileges ?? [],
                  value: controller.checkedPrivilegesValues,
                  onChanged: (values, ids) {
                    controller.users?.privileges = values.map((data) {
                      return PrivilegesReq(
                        idPrivileges: data['value'] as int?,
                        accessName: data['label'] as String?,
                        description: data['description'] as String?,
                      );
                    }).toList();
                  },
                ),
                QTextField(
                  label: "Password",
                  obscure: true,
                  validator: controller.isEditMode ? null : Validator.required,
                  suffixIcon: Icons.password,
                  onChanged: (value) {
                    controller.users?.password = value;
                  },
                ),
                QTextField(
                  label: "Repeat Password",
                  obscure: true,
                  suffixIcon: Icons.password,
                  validator: controller.isEditMode ? null : (value) => Validator.checkPassword(
                      value, controller.users?.password),
                  onChanged: (value) {
                    controller.users?.password = value;
                  },
                ),
                const SizedBox(
                  height: 20.0,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: QActionButton(
        label: "Save",
        onPressed: () async {
          await controller.doSave();
          Get.back();
        },
      ),
    );
  }

  @override
  State<UsersFormView> createState() => UsersFormController();
}
