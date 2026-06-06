import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/shared/widget/logo/logo.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  Widget build(context, LoginController controller) {
    controller.view = this;

    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text("Daily Apps")),
        automaticallyImplyLeading: false,
        actions: const [],
      ),
      body: Container(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                QLogo(),
                const SizedBox(
                  height: 6.0,
                ),
                Text(
                  "Aplikasi Sistem Monitong Karyawan",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
            Form(
              key: controller.formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  QTextField(
                    label: "Username",
                    validator: Validator.required,
                    onChanged: (value) {
                      controller.username = value;
                    },
                  ),
                  QTextField(
                    label: "Password",
                    obscure: true,
                    validator: Validator.required,
                    suffixIcon: Icons.password,
                    onChanged: (value) {
                      controller.password = value;
                    },
                  ),
                  QButton(
                    label: "Login",
                    onPressed: () => controller.doLogin(),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                // Navigate to the registration screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterView()),
                );
              },
              child: const Text("Don't have an account? Register"),
            ),
            const SizedBox(
              height: 50.0,
            ),
          ],
        ),
      ),
    );
  }

  @override
  State<LoginView> createState() => LoginController();
}
