import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class MainNavigationView extends StatefulWidget {
  MainNavigationView({Key? key}) : super(key: key);

  Widget build(context, MainNavigationController controller) {
    controller.view = this;

    return QNavigation(
      mode: QNavigationMode.nav2,
      pages: [
        HomeView(),
        SettingsView(),
      ],
      menus: [
        NavigationMenu(
          icon: Icons.home,
          label: "Home",
        ),
        NavigationMenu(
          icon: Icons.settings,
          label: "Settings",
        ),
      ],
    );
  }

  @override
  State<MainNavigationView> createState() => MainNavigationController();
}
