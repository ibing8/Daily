import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class RolesView extends StatefulWidget {
  const RolesView({Key? key}) : super(key: key);

  Widget build(context, RolesController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Roles"),
        actions: const [],
      ),
      body: controller.roles.isEmpty
        ? Center(
            child: Text("Looks like there’s no data yet. Why not add some?"),
          )
        : ListView.builder(
        itemCount: controller.roles.length,
        padding: const EdgeInsets.all(10.0),
        physics: const ScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          var item = controller.roles.elementAt(index);
          return QDismissible(
            onDismiss: () => controller.deleteRoles(item.roleId!),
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
                      return controller.deleteRoles(item.roleId!);
                    }
                    return Future.value(false);
                  },
                  icon: const Icon(
                    Icons.delete,
                    size: 24.0,
                  ),
                ),
                title: Text(item.roleName.toString()),
                subtitle: Text(item.description.toString()),
                onTap: () async {
                  await Get.to(RolesFormView(
                    item: item,
                  ));
                  controller.getAllRoles();
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Get.to(RolesFormView());
          controller.getAllRoles();
        },
      ),
    );
  }

  @override
  State<RolesView> createState() => RolesController();
}
