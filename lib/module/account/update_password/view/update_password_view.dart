import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/users.dart';

class UpdatePasswordView extends StatefulWidget {
  const UpdatePasswordView({Key? key, this.item}) : super(key: key);
  final Users? item;

  Widget build(context, UpdatePasswordController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Password"),
        actions: const [],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10.0),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 20.0,
                ),
                QTextField(
                  label: "Old Password",
                  obscure: true,
                  suffixIcon: Icons.password,
                  validator: Validator.required,
                  onChanged: (value) {
                    controller.users?.password = value;
                  },
                ),
                QTextField(
                  label: "New Password",
                  obscure: true,
                  suffixIcon: Icons.password,
                  validator: Validator.required,
                  value: null,
                  onChanged: (value) {
                    controller.users?.password = value;
                  },
                ),
                QTextField(
                  label: "Repeat New Password",
                  obscure: true,
                  suffixIcon: Icons.password,
                  validator: (value) => Validator.checkPassword(
                      value, controller.users?.password),
                  onChanged: (value) {
                    controller.users?.password = value;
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
        onPressed: () async {
          await controller.doSave();
          Navigator.push(
              context, MaterialPageRoute(builder: (_) => LoginView()));
        },
      ),
    );
  }

  @override
  State<UpdatePasswordView> createState() => UpdatePasswordController();
}
