
import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/teams_req.dart';

class TeamsFormController extends State<TeamsFormView> {
  static late TeamsFormController instance;
  late TeamsFormView view;

  @override
  void initState() {
    super.initState();
    if (isEditMode) {
      teams = new TeamsReq();
      teams?.teamId = widget.item!.teamId;
      teams?.teamName = widget.item!.teamName;
      teams?.teamDescription = widget.item!.teamDescription;
    }
    instance = this;
    WidgetsBinding.instance.addPostFrameCallback((_) => onReady());
  }

  void onReady() {
    
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.build(context, this);
  
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool get isEditMode => widget.item != null;
  TeamsReq? teams;
  
  doSave() async {
    bool isValid = formKey.currentState!.validate();
    if (!isValid) return;
    if (isEditMode)
      await TeamsService().update(teams!);
    else
      await TeamsService().add(teams!);
    setState(() {});
  }
}
    