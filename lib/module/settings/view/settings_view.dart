import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({Key? key}) : super(key: key);

  Widget build(context, SettingsController controller) {
    controller.view = this;

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Settings")),
      ),
      body: SingleChildScrollView(
        controller: ScrollController(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20.0,
              ),
              child: QLogoInside(),
            ),
            HS6(title: "Settings"),
            ListItem(
              prefixIcon: Icons.update,
              label: "Update Account",
              onTap: () async {
                await Get.to(UpdateAccountView(
                  item: LoginController.instance.users,
                ));
                await UsersService().getUser(AuthService.usernames.toString());
              },
            ),
            ListItem(
              prefixIcon: Icons.password,
              label: "Change password",
              onTap: () async {
                await Get.to(UpdatePasswordView(
                  item: LoginController.instance.users,
                ));
              },
            ),
            ListItem(
              prefixIcon: MdiIcons.logout,
              label: "Logout",
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => LoginView()));
              },
            ),
            const SizedBox(
              height: 100.0,
            ),
          ],
        ),
      ),
    );
  }

  @override
  State<SettingsView> createState() => SettingsController();
}
