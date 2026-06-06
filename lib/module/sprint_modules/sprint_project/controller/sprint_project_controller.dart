import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/response/sprint_project.dart';
import 'package:daily_apps/model/response/teams.dart';
import 'package:daily_apps/service/sprint/sprint_project_service.dart';

class SprintProjectController extends State<SprintProjectView> {
  static late SprintProjectController instance;
  late SprintProjectView view;

  @override
  void initState() {
    super.initState();
    getAllSprintProject();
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

  List<SprintProject> project = [];
  List<Teams> teams = [];
  List<DropdownModel> dropdown = [];
  List<DropdownModel> defaultItem = [
    new DropdownModel(label: 'To Do', value: 0),
    new DropdownModel(label: 'In Progress', value: 1),
    new DropdownModel(label: 'Done', value: 2),
    new DropdownModel(label: 'Drop', value: 3),
  ];

  getAllSprintProject() async {
    project = await SprintProjectService().getAll();
    getAllTeams();
    setState(() {});
  }

  getAllTeams() async {
    teams = await TeamsService().getAll();
    teams.forEach((el) =>
        dropdown.add(DropdownModel(label: el.teamName, value: el.teamId)));
  }

  deleteSprintProject(String sprintId) async {
    await SprintProjectService().delete(sprintId);
    getAllSprintProject();
  }

  updateStatus(String id, String status) async {
    await SprintProjectService().updateStatus(id, status);
    getAllSprintProject();
  }
}
