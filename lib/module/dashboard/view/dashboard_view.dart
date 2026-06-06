import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class DashboardView extends StatefulWidget {
  DashboardView({Key? key}) : super(key: key);

  Widget build(context, DashboardController controller) {
    controller.view = this;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: const [],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 40.0,
            ),
            QLogoInside(),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  const SizedBox(
                    height: 70.0,
                  ),
                  QStatistic(
                    label: "Total Task Finished",
                    value: (controller.report?.tTasksTeams?.firstWhere((key) => key.status == 'Done', orElse: null).status_total) ?? 0,
                    icon: Icons.check_circle_outline,
                  ),
                  QStatistic(
                    label: "Total Task Not Finished",
                    value: (controller.report?.tTasksTeams?.where((task) => task.status != 'Done').map((task) => task.status_total).fold(0, (sum, total) => sum! + total!)) ?? 0,
                    icon: Icons.cancel_outlined,
                  ),
                  QStatistic(
                    label: "Percentage Total Task Not Finished",
                    isPercent: true,
                    value: controller.report?.tTasksFailedPercent?.truncate() ?? 0,
                    icon: Icons.pie_chart_outline,
                  ),
                  QStatistic(
                    label: "Percentage Total Task Finished",
                    isPercent: true,
                    value: controller.report?.tTasksDoneTargetPercentage?.truncate() ?? 0,
                    icon: Icons.show_chart_outlined,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  State<DashboardView> createState() => DashboardController();
}
