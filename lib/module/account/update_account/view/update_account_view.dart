import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/users.dart';

class UpdateAccountView extends StatefulWidget {
  const UpdateAccountView({Key? key, this.item}) : super(key: key);
  final Users? item;

  Widget build(context, UpdateAccountController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Account"),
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
                  label: "Username",
                  validator: Validator.required,
                  enabled: false,
                  value: controller.users?.username,
                  onChanged: (value) {
                    controller.users?.username = value;
                  },
                ),
                QTextField(
                  label: "Name",
                  validator: Validator.required,
                  value: controller.users?.name,
                  onChanged: (value) {
                    controller.users?.name = value;
                  },
                ),
                QNumberField(
                  label: "No HP",
                  validator: Validator.required,
                  value: controller.users?.noHp,
                  onChanged: (value) {
                    controller.users?.noHp = value;
                  },
                ),
                QTextField(
                  label: "Email",
                  validator: Validator.email,
                  suffixIcon: Icons.email,
                  value: controller.users?.email,
                  onChanged: (value) {
                    controller.users?.email = value;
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
          Get.back();
        },
      ),
    );
  }

  @override
  State<UpdateAccountView> createState() => UpdateAccountController();
}
