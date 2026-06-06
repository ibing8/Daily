import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/sprint_backlog_req.dart';
import 'package:daily_apps/model/response/sprint_backlog.dart';
import 'package:daily_apps/model/response/sprint_project.dart';

class SprintBacklogFormView extends StatefulWidget {
  const SprintBacklogFormView(
      {Key? key, this.item, this.dropdownList, this.projectList})
      : super(key: key);
  final SprintBacklog? item;
  final List<SprintProject>? projectList;
  final List<DropdownModel>? dropdownList;

  Widget build(context, SprintBacklogFormController controller) {
    controller.view = this;
    if (!controller.isEditMode) controller.backlog = new SprintBacklogReq();
    return Scaffold(
      appBar: AppBar(
        title: Text(!controller.isEditMode
            ? "Add Sprint Backlog"
            : "Edit Sprint Backlog"),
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
                          .parse(controller.backlog!.startDate.toString())
                      : controller.backlog?.startDate == null
                          ? null
                          : controller.formattedDate
                              .parse(controller.backlog!.startDate.toString()),
                  firstDate: DateTime.now(),
                  onChanged: (value) {
                    final maxEndDate = value.add(Duration(days: 14));
                    controller.maxStartDate = value;
                    controller.maxEndDate = maxEndDate;

                    controller.backlog?.endDate = null;
                    controller.onReady();
                  },
                ),
                QDatePicker(
                  label: "End Date",
                  validator: Validator.required,
                  value: controller.isEditMode
                      ? controller.formattedDate
                          .parse(controller.backlog!.endDate.toString())
                      : controller.backlog?.endDate == null
                          ? null
                          : controller.formattedDate
                              .parse(controller.backlog!.endDate.toString()),
                  initial: controller.maxStartDate,
                  firstDate: controller.maxStartDate,
                  lastDate: controller.maxEndDate,
                  onChanged: (value) {
                    controller.backlog?.startDate = controller.formattedDate
                        .format(controller.maxStartDate);
                    controller.backlog?.endDate =
                        controller.formattedDate.format(value);
                  },
                ),
                QDropdownField(
                  label: "Project Code",
                  enabled: !controller.isEditMode,
                  validator: Validator.required,
                  items: controller.dropdown!.toList(),
                  value: controller.getOneData?.value ?? null,
                  onChanged: (value, label) {
                    SprintProject? project = controller.projectList!
                        .where((element) => element.sprintId == label)
                        .firstOrNull;
                    if (project != null)
                      controller.backlog?.sprintId = project.sprintId;
                  },
                  hint: controller.projectName,
                ),
                QTextField(
                  label: "Backlog Name",
                  validator: Validator.required,
                  value: controller.backlog?.eventName,
                  onChanged: (value) {
                    controller.backlog?.eventName = value;
                  },
                ),
                QMemoField(
                  label: "Backlog Description",
                  validator: Validator.required,
                  value: controller.backlog?.eventDescription,
                  onChanged: (value) {
                    controller.backlog?.eventDescription = value;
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
          bool isValid = await controller.validate(controller.backlog);
          if (isValid) {
            await controller.doSave(controller.backlog);
            Get.back();
          }
        },
      ),
    );
  }

  @override
  State<SprintBacklogFormView> createState() => SprintBacklogFormController();
}
