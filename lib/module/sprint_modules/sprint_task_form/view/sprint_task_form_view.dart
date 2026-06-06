import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/sprint_task_req.dart';
import 'package:daily_apps/model/response/sprint_backlog.dart';
import 'package:daily_apps/model/response/sprint_project.dart';
import 'package:daily_apps/model/response/sprint_task.dart';

class SprintTaskFormView extends StatefulWidget {
  const SprintTaskFormView(
      {Key? key,
      this.item,
      this.projectList,
      this.dropdownPList,
      this.dropdownBList})
      : super(key: key);
  final SprintTask? item;
  final List<SprintProject>? projectList;
  final List<DropdownModel>? dropdownPList;
  final Map<String, List<DropdownModel>>? dropdownBList;

  Widget build(context, SprintTaskFormController controller) {
    controller.view = this;
    if (!controller.isEditMode) controller.task = new SprintTaskReq();
    return Scaffold(
      appBar: AppBar(
        title: Text(!controller.isEditMode
            ? "Add Sprint Task"
            : "Edit Sprint Task"),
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
                          .parse(controller.task!.startDate.toString())
                      : controller.task?.startDate == null
                          ? null
                          : controller.formattedDate
                              .parse(controller.task!.startDate.toString()),
                  firstDate: DateTime.now(),
                  onChanged: (value) {
                    final maxEndDate = value.add(Duration(days: 14));
                    controller.maxStartDate = value;
                    controller.maxEndDate = maxEndDate;

                    controller.task?.endDate = null;
                    controller.onReady();
                  },
                ),
                QDatePicker(
                  label: "End Date",
                  validator: Validator.required,
                  value: controller.isEditMode
                      ? controller.formattedDate
                          .parse(controller.task!.endDate.toString())
                      : controller.task?.endDate == null
                          ? null
                          : controller.formattedDate
                              .parse(controller.task!.endDate.toString()),
                  initial: controller.maxStartDate,
                  firstDate: controller.maxStartDate,
                  lastDate: controller.maxEndDate,
                  onChanged: (value) {
                    controller.maxEndDate = value;
                  },
                ),
                QDropdownField(
                  label: "Project Code",
                  enabled: !controller.isEditMode,
                  validator: Validator.required,
                  items: controller.dropdownProject ?? [],
                  value: controller.getOneData?.value ?? null,
                  onChanged: (value, label) {
                    SprintProject? project = controller.projectList!
                        .where((element) => element.sprintId == label)
                        .firstOrNull;
                    if (project != null) {
                      controller.dropdownBacklog =
                          controller.setDropdownBacklog(project.sprintId);
                      controller.projectName = project.sprintName;
                      controller.onReady();
                    }
                  },
                  hint: controller.projectName,
                ),
                QDropdownField(
                  label: "Backlog Code",
                  dynamicValue: controller.dropdownBacklog?.isNotEmpty ?? false,
                  enabled: !controller.isEditMode,
                  validator: Validator.required,
                  items: controller.dropdownBacklog ?? [],
                  value: controller.getOneDataB?.value ?? null,
                  onChanged: (value, label) {
                    SprintBacklog? backlog;
                    for (final item in controller.projectList!) {
                      if (item.events == null) continue;
                      if (item.events!.any((el) => el.eventId == label))
                        backlog = item.events!
                            .firstWhere((el) => el.eventId == label);
                    }
                    if (backlog != null) {
                      controller.backlogName = backlog.eventName;
                      controller.eventId = backlog.eventId;
                      controller.onReady();
                    }
                  },
                  hint: controller.backlogName,
                ),
                QTextField(
                  label: "Task Name",
                  validator: Validator.required,
                  value: controller.task?.eventDetName,
                  onChanged: (value) {
                    controller.task?.eventId = controller.eventId;
                    controller.task?.startDate = controller.formattedDate
                        .format(controller.maxStartDate);
                    controller.task?.endDate =
                        controller.formattedDate.format(controller.maxEndDate);
                    controller.task?.eventDetName = value;
                  },
                ),
                QMemoField(
                  label: "Task Description",
                  validator: Validator.required,
                  value: controller.task?.eventDetDescription,
                  onChanged: (value) {
                    controller.task?.eventDetDescription = value;
                  },
                ),
                QTextField(
                  label: "Story Point",
                  validator: Validator.required,
                  value: controller.task?.storyPoint,
                  onChanged: (value) {
                    controller.task?.storyPoint = value;
                  },
                ),
                QTextField(
                  label: "Target",
                  validator: Validator.required,
                  value: controller.task?.target,
                  onChanged: (value) {
                    controller.task?.target = value;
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
          controller.task?.eventId = controller.eventId; 
          bool isValid = await controller.validate(controller.task);
          if (isValid) {
            await controller.doSave(controller.task);
            Get.back();
          }
        },
      ),
    );
  }

  @override
  State<SprintTaskFormView> createState() => SprintTaskFormController();
}
