import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/roles.dart';

class RolesController extends State<RolesView> {
  static late RolesController instance;
  late RolesView view;

  @override
  void initState() {
    super.initState();
    getAllRoles();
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
  
  List<Roles> roles = [];
  getAllRoles() async {
    roles = await RolesService().getAll();
    setState(() {});
  }

  deleteRoles(int roleId) async {
    await RolesService().delete(roleId);
    getAllRoles();
  }
}
