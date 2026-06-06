
import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/report_kpi.dart';
import 'package:daily_apps/service/reports/report_kpi_service.dart';
import '../view/kpi_view.dart';

class KpiController extends State<KpiView> {
  static late KpiController instance;
  late KpiView view;

  @override
  void initState() {
    getKpi();
    super.initState();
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

  ReportKpi? kpi;

  getKpi() async {
    kpi = (await ReportKpiService().getReportKpi()) as ReportKpi;
    setState(() {}); 
  }
}
    