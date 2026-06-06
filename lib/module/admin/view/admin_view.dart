import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class AdminView extends StatefulWidget {
  const AdminView({Key? key}) : super(key: key);

  Widget build(context, AdminController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Usermanagement"),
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
                    height: 60.0,
                  ),
                  ListItem(
                    prefixIcon: Icons.groups,
                    label: "Users",
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => UsersView()));
                    },
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  ListItem(
                    prefixIcon: Icons.groups_3,
                    label: "Roles",
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => RolesView()));
                    },
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  ListItem(
                    prefixIcon: Icons.diversity_3,
                    label: "Teams",
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => TeamsView()));
                    },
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
  State<AdminView> createState() => AdminController();
}
