import 'package:flutter/material.dart';
import 'package:daily_apps/model/response/report_dashboard.dart';
import 'package:daily_apps/service/reports/report_dashboard_service.dart';
import '../view/dashboard_view.dart';

class DashboardController extends State<DashboardView> {
  static late DashboardController instance;
  late DashboardView view;

  @override
  void initState() {
    instance = this;
    getReport();
    super.initState();
  }

  @override
  void dispose() => super.dispose();

  @override
  Widget build(BuildContext context) => widget.build(context, this);

  ReportDashboard? report;

  getReport() async {
    report = (await ReportDashboardService().getReportDashboard()) as ReportDashboard?;
    setState(() {});
  }
}
