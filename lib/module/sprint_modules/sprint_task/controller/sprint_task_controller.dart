import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/response/sprint_project.dart';
import 'package:daily_apps/model/response/sprint_task.dart';
import 'package:daily_apps/service/sprint/sprint_project_service.dart';
import 'package:daily_apps/service/sprint/sprint_task_service.dart';
import '../view/sprint_task_view.dart';

class SprintTaskController extends State<SprintTaskView> {
  static late SprintTaskController instance;
  late SprintTaskView view;

  @override
  void initState() {
    super.initState();
    getAllSprintTask();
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

  List<SprintTask> task = [];
  List<SprintProject> listProject = [];
  List<DropdownModel> dropdownProject = [];
  Map<String, List<DropdownModel>> dropdownBacklog = Map();
  List<DropdownModel> defaultItem = [
    new DropdownModel(label: 'To Do', value: 0),
    new DropdownModel(label: 'In Progress', value: 1),
    new DropdownModel(label: 'Done', value: 2),
    new DropdownModel(label: 'Drop', value: 3),
  ];

  getAllSprintTask() async {
    task = await SprintTaskService().getAll();
    getAllSprintBacklog();
    setState(() {});
  }

  getAllSprintBacklog() async {
    listProject = await SprintProjectService().getAll();
    dropdownProject.clear();
    dropdownBacklog.clear();
    int i = 1;
    for (final project in listProject) {
      dropdownProject.add(DropdownModel(label: project.sprintId, value: i));

      int j = 1;
      for (final event in project.events ?? []) {
        dropdownBacklog[event.sprintId.toString()] ??= [];

        dropdownBacklog[event.sprintId.toString()]!
            .add(DropdownModel(label: event.eventId, value: j));
        j++;
      }

      i++;
    }
  }

  deleteSprintTask(String eventDetId) async {
    await SprintTaskService().delete(eventDetId);
    getAllSprintTask();
  }

  updateStatus(String id, String status) async {
    await SprintTaskService().updateStatus(id, status);
    getAllSprintTask();
  }
}
