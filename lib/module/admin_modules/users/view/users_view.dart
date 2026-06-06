import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class UsersView extends StatefulWidget {
  const UsersView({Key? key}) : super(key: key);

  Widget build(context, UsersController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Users"),
        actions: [],
      ),
      body: controller.users.isEmpty
        ? Center(
            child: Text("Looks like there’s no data yet. Why not add some?"),
          )
        : ListView.builder(
        itemCount: controller.users.length,
        padding: const EdgeInsets.all(10.0),
        physics: const ScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          var item = controller.users.elementAt(index);
          return QDismissible(
            onDismiss: () => controller.deleteUsers(item.username.toString()),
            child: Card(
              child: ListTile(
                leading: Icon(
                  Icons.person,
                  color: Colors.green,
                  size: 50.0,
                ),
                trailing: IconButton(
                  onPressed: () async {
                    final confirm = await showConfirmationDialog();

                    if (confirm) {
                      return controller.deleteUsers(item.username.toString());
                    }
                    return Future.value(false);
                  },
                  icon: const Icon(
                    Icons.delete,
                    size: 24.0,
                  ),
                ),
                title: Text(item.username.toString()),
                subtitle: Text(item.name.toString()),
                onTap: () async {
                  await Get.to(UsersFormView(
                    item: item,
                    dropdownList: controller.dropdown,
                    teamsList: controller.teams,
                    rolesList: controller.checkRolesItems,
                    privilegesList: controller.checkPrivilegesItems,
                  ));
                  controller.getAllUsers();
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Get.to(UsersFormView(
            dropdownList: controller.dropdown,
            teamsList: controller.teams,
            rolesList: controller.checkRolesItems,
            privilegesList: controller.checkPrivilegesItems,
          ));
          controller.getAllUsers();
        },
      ),
    );
  }

  @override
  State<UsersView> createState() => UsersController();
}
