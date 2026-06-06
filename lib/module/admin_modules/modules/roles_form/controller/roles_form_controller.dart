
import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/request/roles_req.dart';
import '../view/roles_form_view.dart';

class RolesFormController extends State<RolesFormView> {
  static late RolesFormController instance;
  late RolesFormView view;

  @override
  void initState() {
    super.initState();
    if (isEditMode) {
      roles = new RolesReq();
      roles?.roleId = widget.item!.roleId;
      roles?.roleName = widget.item!.roleName;
      roles?.description = widget.item!.description;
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
  RolesReq? roles;
  
  doSave() async {
    bool isValid = formKey.currentState!.validate();
    if (!isValid) return;
    if (isEditMode)
      await RolesService().update(roles!);
    else
      await RolesService().add(roles!);
    setState(() {});
  }
}
    