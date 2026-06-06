import 'package:daily_apps/service/reports/report_export_service.dart';
import 'package:daily_apps/shared/util/dialog/confirmation_dialog_update.dart';
import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class SprintProjectView extends StatefulWidget {
  const SprintProjectView({Key? key}) : super(key: key);

  Widget build(context, SprintProjectController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sprint Project"),
        actions: [
          ElevatedButton.icon(
            onPressed: () async {
              showLoading();
              await ReportExportService().exportReportProject();
              hideLoading();
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.black,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.0),
            ),
            icon: Icon(Icons.download, size: 24.0),
            label: Text('Download PDF'),
          ),
          SizedBox(
            width: 12.0,
          ),
        ],
      ),
      body: controller.project.isEmpty
          ? Center(
              child: Text("Looks like there’s no data yet. Why not add some?"),
            )
          : ListView.builder(
              itemCount: controller.project.length,
              padding: const EdgeInsets.all(10.0),
              physics: const ScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                var item = controller.project.elementAt(index);
                return QDismissible(
                  onDismiss: () =>
                      controller.deleteSprintProject(item.sprintId.toString()),
                  child: Card(
                    child: ListTile(
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () async {
                              final result = await showConfirmationDialogUpdate(
                                  status: item.statusSprint);
                              String valueStatus = result['status'] == '1'
                                  ? '0'
                                  : result['status'].toString() == '2'
                                      ? '1'
                                      : result['status'].toString() == '3'
                                          ? '2'
                                          : result['status'].toString() == '4'
                                              ? '3'
                                              : '0';

                              if (result['confirm']) {
                                return controller.updateStatus(
                                    item.sprintId.toString(), valueStatus);
                              }
                              return Future.value(false);
                            },
                            icon: const Icon(
                              Icons.update,
                              size: 24.0,
                            ),
                          ),
                          IconButton(
                            onPressed: () async {
                              final confirm = await showConfirmationDialog();

                              if (confirm) {
                                return controller.deleteSprintProject(
                                    item.sprintId.toString());
                              }
                              return Future.value(false);
                            },
                            icon: const Icon(
                              Icons.delete,
                              size: 24.0,
                            ),
                          ),
                        ],
                      ),
                      title: Text(item.sprintId.toString()),
                      subtitle: Text(
                          "Project : ${item.sprintName}\nScope : ${item.scope}\nSprint: 14\nStatus : ${controller.defaultItem.where((key) => key.value.toString() == item.statusSprint).first.label}"),
                      onTap: () async {
                        await Get.to(SprintProjectFormView(
                            item: item,
                            dropdownList: controller.dropdown,
                            teamsList: controller.teams));
                        controller.getAllSprintProject();
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Get.to(SprintProjectFormView(
              dropdownList: controller.dropdown, teamsList: controller.teams));
          controller.getAllSprintProject();
        },
      ),
    );
  }

  @override
  State<SprintProjectView> createState() => SprintProjectController();
}
