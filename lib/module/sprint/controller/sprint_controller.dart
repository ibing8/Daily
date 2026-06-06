import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import '../view/sprint_view.dart';

class SprintController extends State<SprintView> {
  static late SprintController instance;
  late SprintView view;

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
