import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/sprint_project_req.dart';
import 'package:daily_apps/model/response/sprint_project.dart';
import 'package:daily_apps/model/response/teams.dart';

class SprintProjectFormView extends StatefulWidget {
  const SprintProjectFormView(
      {Key? key, this.item, this.dropdownList, this.teamsList})
      : super(key: key);
  final SprintProject? item;
  final List<Teams>? teamsList;
  final List<DropdownModel>? dropdownList;

  Widget build(context, SprintProjectFormController controller) {
    controller.view = this;
    if (!controller.isEditMode) controller.project = new SprintProjectReq();
    return Scaffold(
      appBar: AppBar(
        title: Text(!controller.isEditMode
            ? "Add Sprint Project"
            : "Edit Sprint Project"),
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
                QDatePicker(
                  label: "Start Date",
                  validator: Validator.required,
                  value: controller.isEditMode
                      ? controller.formattedDate
                          .parse(controller.project!.startDate.toString())
                      : controller.project?.startDate == null
                          ? null
                          : controller.formattedDate
                              .parse(controller.project!.startDate.toString()),
                  firstDate: DateTime.now(),
                  onChanged: (value) {
                    final maxEndDate = value.add(Duration(days: 14));
                    controller.maxStartDate = value;
                    controller.maxEndDate = maxEndDate;

                    controller.project?.endDate = null;
                    controller.onReady();
                  },
                ),
                QDatePicker(
                  label: "End Date",
                  validator: Validator.required,
                  value: controller.isEditMode
                      ? controller.formattedDate
                          .parse(controller.project!.endDate.toString())
                      : controller.project?.endDate == null
                          ? null
                          : controller.formattedDate
                              .parse(controller.project!.endDate.toString()),
                  initial: controller.maxStartDate,
                  firstDate: controller.maxStartDate,
                  lastDate: controller.maxEndDate,
                  onChanged: (value) {
                    controller.project?.startDate =
                        controller.formattedDate.format(controller.maxStartDate);
                    controller.project?.endDate =
                        controller.formattedDate.format(value);
                  },
                ),
                if (controller.isEditMode)
                  QTextField(
                    label: "Project Code",
                    validator: Validator.required,
                    enabled: true,
                    value: controller.project?.sprintId,
                    onChanged: (value) {
                      if (controller.isEditMode)
                        controller.project?.sprintId = value;
                    },
                  ),
                QTextField(
                  label: "Project Name",
                  validator: Validator.required,
                  value: controller.project?.sprintName,
                  onChanged: (value) {
                    controller.project?.sprintName = value;
                  },
                ),
                QMemoField(
                  label: "Project Description",
                  validator: Validator.required,
                  value: controller.project?.sprintDescription,
                  onChanged: (value) {
                    controller.project?.sprintDescription = value;
                  },
                ),
                QDropdownField(
                    label: "Scope",
                    validator: Validator.required,
                    items: [
                      DropdownModel(label: 'Low', value: 1),
                      DropdownModel(label: 'Medium', value: 2),
                      DropdownModel(label: 'High', value: 3),
                    ],
                    value: controller.project?.scope == 'Low'
                        ? 1
                        : controller.project?.scope == 'Medium'
                            ? 2
                            : controller.project?.scope == 'High'
                                ? 3
                                : null,
                    onChanged: (value, label) {
                      if (!controller.isEditMode) {
                        controller.project?.scope = label;
                      }
                    }),
                QDropdownField(
                    label: "Teams",
                    enabled: !controller.isEditMode,
                    validator: Validator.required,
                    items: controller.dropdown!.toList(),
                    value: controller.getOneData?.value ?? null,
                    onChanged: (value, label) {
                      if (!controller.isEditMode) {
                        Teams? team = controller.teams!
                            .where((element) => element.teamId == value)
                            .firstOrNull;
                        if (team != null)
                          controller.project?.teamId = team.teamId.toString();
                      }
                    }),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: QActionButton(
        label: "Save",
        onPressed: () async {
          bool isValid = await controller.validate(controller.project);
          if (isValid) {
            await controller.doSave(controller.project);
            Get.back();
          }
        },
      ),
    );
  }

  @override
  State<SprintProjectFormView> createState() => SprintProjectFormController();
}
