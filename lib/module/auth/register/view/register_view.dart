import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({Key? key}) : super(key: key);

  Widget build(context, RegisterController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        actions: const [],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10.0),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(
                  height: 20.0,
                ),
                QTextField(
                  label: "Username",
                  validator: Validator.required,
                  value: controller.users.username,
                  onChanged: (value) {
                    controller.users.username = value;
                  },
                ),
                QTextField(
                  label: "Name",
                  validator: Validator.required,
                  value: controller.users.name,
                  onChanged: (value) {
                    controller.users.name = value;
                  },
                ),
                QNumberField(
                  label: "No HP",
                  validator: Validator.required,
                  onChanged: (value) {
                    controller.users.noHp = value;
                  },
                ),
                QTextField(
                  label: "Email",
                  validator: Validator.email,
                  suffixIcon: Icons.email,
                  onChanged: (value) {
                    controller.users.email = value;
                  },
                ),
                QTextField(
                  label: "Password",
                  obscure: true,
                  validator: Validator.required,
                  suffixIcon: Icons.password,
                  value: controller.users.password,
                  onChanged: (value) {
                    controller.users.password = value;
                  },
                ),
                QTextField(
                  label: "Repeat Password",
                  obscure: true,
                  suffixIcon: Icons.password,
                  validator: (value) => Validator.checkPassword(
                      value, controller.users.password),
                  onChanged: (value) {
                    controller.users.password = value;
                  },
                ),
                const SizedBox(
                  height: 20.0,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: QActionButton(
        label: "Save",
        onPressed: () => controller.doSave(),
      ),
    );
  }

  @override
  State<RegisterView> createState() => RegisterController();
}
