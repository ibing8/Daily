import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/sprint_project_req.dart';
import 'package:daily_apps/model/response/teams.dart';
import 'package:daily_apps/service/sprint/sprint_project_service.dart';

class SprintProjectFormController extends State<SprintProjectFormView> {
  static late SprintProjectFormController instance;
  late SprintProjectFormView view;

  @override
  void initState() {
    super.initState();
    dropdown = widget.dropdownList;
    teams = widget.teamsList;
    if (isEditMode) {
      project = new SprintProjectReq();
      project?.sprintId = widget.item!.sprintId;
      project?.sprintName = widget.item!.sprintName;
      project?.sprintDescription = widget.item!.sprintDescription;
      project?.scope = widget.item!.scope;
      project?.startDate = widget.item!.startDate;
      project?.endDate = widget.item!.endDate;
      project?.teamId = widget.item!.teams!.teamId.toString();
      project?.status = widget.item!.statusSprint;
    }
    if (project?.teamId != null)
      getOneData = dropdown!
          .where((key) => key.value == int.parse(project!.teamId.toString()))
          .first;
    instance = this;
    WidgetsBinding.instance.addPostFrameCallback((_) => onReady());
  }

  void onReady() {
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.build(context, this);

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool get isEditMode => widget.item != null;
  SprintProjectReq? project;
  List<Teams>? teams;
  List<DropdownModel>? dropdown;
  DropdownModel? getOneData;
  final formattedDate = DateFormat('yyyy-MM-dd');
  DateTime maxStartDate = DateTime.now();
  DateTime maxEndDate = DateTime(2100);

  doSave(SprintProjectReq? req) async {
    if (isEditMode)
      await SprintProjectService().update(req!);
    else
      await SprintProjectService().add(req!);
    setState(() {});
  }

  bool validate(SprintProjectReq? req) {
    final isValid = formKey.currentState!.validate();
    if (!isValid ||
        req == null ||
        req.sprintName == null ||
        req.sprintDescription == null ||
        req.startDate == null ||
        req.endDate == null ||
        req.scope == null ||
        req.teamId == null) {
      showInfoDialog("Please fill in all required fields before saving.");
      return false;
    }
    return true;
  }
}
