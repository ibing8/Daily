import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/response/sprint_backlog.dart';
import 'package:daily_apps/model/response/sprint_project.dart';
import 'package:daily_apps/service/sprint/sprint_backlog_service.dart';
import 'package:daily_apps/service/sprint/sprint_project_service.dart';
import '../view/sprint_backlog_view.dart';

class SprintBacklogController extends State<SprintBacklogView> {
  static late SprintBacklogController instance;
  late SprintBacklogView view;

  @override
  void initState() {
    super.initState();
    getAllSprintBacklog();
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

  List<SprintBacklog> backlog = [];
  List<SprintProject> listProject = [];
  List<DropdownModel> dropdown = [];
  getAllSprintBacklog() async {
    backlog = await SprintBacklogService().getAll();
    getAllSprintProject();
    setState(() {});
  }
  List<DropdownModel> defaultItem = [
    new DropdownModel(label: 'To Do', value: 0),
    new DropdownModel(label: 'In Progress', value: 1),
    new DropdownModel(label: 'Done', value: 2),
    new DropdownModel(label: 'Drop', value: 3),
  ];

  getAllSprintProject() async {
    listProject = await SprintProjectService().getAll();
    dropdown.clear();
    int i = 1;
    listProject.forEach((el) {
      dropdown.add(DropdownModel(label: el.sprintId, value: i));
      i++;
    });
  }

  deleteSprintBacklog(String eventId) async {
    await SprintBacklogService().delete(eventId);
    getAllSprintBacklog();
  }

  updateStatus(String id, String status) async {
    await SprintBacklogService().updateStatus(id, status);
    getAllSprintBacklog();
  }
}
