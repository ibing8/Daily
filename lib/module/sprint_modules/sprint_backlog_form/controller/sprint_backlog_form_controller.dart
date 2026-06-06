import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/sprint_backlog_req.dart';
import 'package:daily_apps/model/response/sprint_project.dart';
import 'package:daily_apps/service/sprint/sprint_backlog_service.dart';

class SprintBacklogFormController extends State<SprintBacklogFormView> {
  static late SprintBacklogFormController instance;
  late SprintBacklogFormView view;

  @override
  void initState() {
    super.initState();
    dropdown = widget.dropdownList;
    projectList = widget.projectList;
    if (isEditMode) {
      backlog = new SprintBacklogReq();
      backlog?.eventId = widget.item!.eventId;
      backlog?.eventName = widget.item!.eventName;
      backlog?.eventDescription = widget.item!.eventDescription;
      backlog?.startDate = widget.item!.startDate;
      backlog?.endDate = widget.item!.endDate;
      backlog?.sprintId = widget.item!.sprintId;
      backlog?.eventStatus = widget.item!.eventStatus;
    }
    if (backlog?.sprintId != null) {
      getOneData =
          dropdown!.firstWhere((key) => key.label == backlog!.sprintId);
      projectName = projectList
          ?.firstWhere((key) => key.sprintId == backlog!.sprintId)
          .sprintName;
    }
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
  SprintBacklogReq? backlog;
  List<SprintProject>? projectList;
  List<DropdownModel>? dropdown;
  DropdownModel? getOneData;
  final formattedDate = DateFormat('yyyy-MM-dd');
  DateTime maxStartDate = DateTime.now();
  DateTime maxEndDate = DateTime(2100);
  String? projectName;

  doSave(SprintBacklogReq? req) async {
    print(req?.toJson());
    if (isEditMode)
      await SprintBacklogService().update(req!);
    else
      await SprintBacklogService().add(req!);
    setState(() {});
  }

  bool validate(SprintBacklogReq? req) {
    final isValid = formKey.currentState!.validate();
    if (!isValid ||
        req == null ||
        req.eventName == null ||
        req.eventDescription == null ||
        req.startDate == null ||
        req.endDate == null ||
        req.sprintId == null) {
      showInfoDialog("Please fill in all required fields before saving.");
      return false;
    }
    return true;
  }
}
