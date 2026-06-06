import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/teams_req.dart';
import 'package:daily_apps/model/response/teams.dart';

class TeamsFormView extends StatefulWidget {
  const TeamsFormView({Key? key, this.item}) : super(key: key);
  final Teams? item;

  Widget build(context, TeamsFormController controller) {
    controller.view = this;
    if (!controller.isEditMode) controller.teams = new TeamsReq();
    return Scaffold(
      appBar: AppBar(
        title: Text(!controller.isEditMode ? "Add Teams" : "Edit Teams"),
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
                  label: "Team Name",
                  validator: Validator.required,
                  value: controller.teams?.teamName,
                  onChanged: (value) {
                    controller.teams?.teamName = value;
                  },
                ),
                QTextField(
                  label: "Team Description",
                  validator: Validator.required,
                  value: controller.teams?.teamDescription,
                  onChanged: (value) {
                    controller.teams?.teamDescription = value;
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
  State<TeamsFormView> createState() => TeamsFormController();
}
