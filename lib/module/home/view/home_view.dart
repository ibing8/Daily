import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  Widget build(context, HomeController controller) {
    controller.view = this;

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Daily Apps")),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 50.0,
            ),
            QLogoInside(),
            Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const SizedBox(
                    height: 50.0,
                  ),
                  QGridMenu(
                    items: [
                      {
                        "label": "Dashboard",
                        "icon": Icons.dashboard,
                        "color": Colors.black,
                        "view": DashboardView(),
                      },
                      {
                        "label": "Sprint",
                        "icon": Icons.directions_run,
                        "color": Colors.green,
                        "view": SprintView(),
                      },
                      if (AuthService.users?.teams?.teamName == 'LEAD' || AuthService.users?.teams?.teamName == 'MANAGER' || AuthService.users?.teams?.teamName == 'ADMIN')
                      {
                        "label": "Key Performance Index",
                        "icon": Icons.trending_up,
                        "color": Colors.blue,
                        "view": KpiView(),
                      },
                      if (AuthService.users?.teams?.teamName == 'LEAD' || AuthService.users?.teams?.teamName == 'SM' || AuthService.users?.teams?.teamName == 'ADMIN')
                      {
                        "label": "Usermanagement",
                        "icon": Icons.admin_panel_settings,
                        "color": Colors.blueGrey,
                        "view": AdminView(),
                      }
                    ],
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
  State<HomeView> createState() => HomeController();
}
