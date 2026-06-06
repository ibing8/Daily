import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import '../view/admin_view.dart';

class AdminController extends State<AdminView> {
  static late AdminController instance;
  late AdminView view;

  @override
  void initState() {
    super.initState();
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
}
