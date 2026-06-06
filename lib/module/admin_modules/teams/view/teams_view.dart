import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class TeamsView extends StatefulWidget {
  const TeamsView({Key? key}) : super(key: key);

  Widget build(context, TeamsController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teams"),
        actions: const [],
      ),
      body: controller.teams.isEmpty
        ? Center(
            child: Text("Looks like there’s no data yet. Why not add some?"),
          )
        : ListView.builder(
        itemCount: controller.teams.length,
        padding: const EdgeInsets.all(10.0),
        physics: const ScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          var item = controller.teams.elementAt(index);
          return QDismissible(
            onDismiss: () => controller.deleteTeams(item.teamId!),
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
                      return controller.deleteTeams(item.teamId!);
                    }
                    return Future.value(false);
                  },
                  icon: const Icon(
                    Icons.delete,
                    size: 24.0,
                  ),
                ),
                title: Text(item.teamName.toString()),
                subtitle: Text(item.teamDescription.toString()),
                onTap: () async {
                  await Get.to(TeamsFormView(
                    item: item,
                  ));
                  controller.getAllTeams();
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Get.to(TeamsFormView());
          controller.getAllTeams();
        },
      ),
    );
  }

  @override
  State<TeamsView> createState() => TeamsController();
}
