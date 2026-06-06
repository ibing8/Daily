import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class SettingsController extends State<SettingsView> {
  static late SettingsController instance;
  late SettingsView view;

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
