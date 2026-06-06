import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/roles_req.dart';
import 'package:daily_apps/model/response/roles.dart';

class RolesFormView extends StatefulWidget {
  const RolesFormView({Key? key, this.item}) : super(key: key);
  final Roles? item;

  Widget build(context, RolesFormController controller) {
    controller.view = this;
    if (!controller.isEditMode) controller.roles = new RolesReq();
    return Scaffold(
      appBar: AppBar(
        title: Text(!controller.isEditMode ? "Add Roles" : "Edit Roles"),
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
                  label: "Role Name",
                  validator: Validator.required,
                  value: controller.roles?.roleName,
                  onChanged: (value) {
                    controller.roles?.roleName = value;
                  },
                ),
                QTextField(
                  label: "Role Description",
                  validator: Validator.required,
                  value: controller.roles?.description,
                  onChanged: (value) {
                    controller.roles?.description = value;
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
  State<RolesFormView> createState() => RolesFormController();
}
