import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/dropdown.dart';
import 'package:daily_apps/model/request/sprint_task_req.dart';
import 'package:daily_apps/model/response/sprint_project.dart';
import 'package:daily_apps/service/sprint/sprint_task_service.dart';

class SprintTaskFormController extends State<SprintTaskFormView> {
  static late SprintTaskFormController instance;
  late SprintTaskFormView view;

  @override
  void initState() {
    super.initState();
    dropdownProject = widget.dropdownPList;
    mapBacklog = widget.dropdownBList;
    projectList = widget.projectList;
    if (isEditMode) {
      task = new SprintTaskReq();
      task?.eventDetId = widget.item!.eventDetId;
      task?.eventDetName = widget.item!.eventDetName;
      task?.eventDetDescription = widget.item!.eventDetDescription;
      task?.startDate = widget.item!.startDate;
      task?.endDate = widget.item!.endDate;
      task?.eventDetStatus = widget.item!.eventDetStatus;
      task?.storyPoint = widget.item!.storyPoint;
      task?.target = widget.item!.target;
      task?.eventId = widget.item!.eventId;
    }
    if (task?.eventId != null) {
      final dataP = projectList
          ?.where((key) => key.events!.length > 0 &&
              key.events
                  ?.firstWhere((el) => el.eventId == task?.eventId)
                  .eventId ==
              task?.eventId)
          .first;
      getOneData =
          dropdownProject!.firstWhere((key) => key.label == dataP?.sprintId);
      projectName = dataP?.sprintName;

      if (dataP?.events != null &&
          dataP!.events!.any((el) => el.eventId == task?.eventId)) {
        dropdownBacklog = setDropdownBacklog(dataP.sprintId);
        getOneDataB =
            dropdownBacklog?.firstWhere((el) => el.label == task?.eventId);
        final dataB =
            dataP.events!.firstWhere((el) => el.eventId == task?.eventId);
        backlogName = dataB.eventName;
        eventId = task?.eventId;
      }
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
  SprintTaskReq? task;
  List<SprintProject>? projectList;
  List<DropdownModel>? dropdownProject;
  List<DropdownModel>? dropdownBacklog;
  Map<String, List<DropdownModel>>? mapBacklog;
  DropdownModel? getOneData;
  DropdownModel? getOneDataB;
  final formattedDate = DateFormat('yyyy-MM-dd');
  DateTime maxStartDate = DateTime.now();
  DateTime maxEndDate = DateTime(2100);
  String? projectName;
  String? backlogName;
  String? eventId;

  List<DropdownModel> setDropdownBacklog(String? sprintId) {
    if (sprintId != null && mapBacklog!.containsKey(sprintId)) {
      return mapBacklog![sprintId]!;
    }
    return [];
  }

  doSave(SprintTaskReq? req) async {
    if (isEditMode)
      await SprintTaskService().update(req!);
    else
      await SprintTaskService().add(req!);
    setState(() {});
  }

  bool validate(SprintTaskReq? req) {
    final isValid = formKey.currentState!.validate();
    if (!isValid ||
        req == null ||
        req.eventDetName == null ||
        req.eventDetDescription == null ||
        req.startDate == null ||
        req.endDate == null ||
        req.storyPoint == null ||
        req.target == null ||
        req.eventId == null) {
      showInfoDialog("Please fill in all required fields before saving.");
      return false;
    }
    return true;
  }
}
