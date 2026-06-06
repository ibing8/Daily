import 'package:daily_apps/service/reports/report_export_service.dart';
import 'package:daily_apps/shared/util/dialog/confirmation_dialog_update.dart';
import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class SprintTaskView extends StatefulWidget {
  const SprintTaskView({Key? key}) : super(key: key);

  Widget build(context, SprintTaskController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sprint Task"),
        actions: [
          ElevatedButton.icon(
            onPressed: () async {
              showLoading();
              await ReportExportService().exportReportTask();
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
      body: controller.task.isEmpty
          ? Center(
              child: Text("Looks like there’s no data yet. Why not add some?"),
            )
          : ListView.builder(
              itemCount: controller.task.length,
              padding: const EdgeInsets.all(10.0),
              physics: const ScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                var item = controller.task.elementAt(index);
                return QDismissible(
                  onDismiss: () =>
                      controller.deleteSprintTask(item.eventDetId.toString()),
                  child: Card(
                    child: ListTile(
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () async {
                              final result =
                                  await showConfirmationDialogUpdate(status: item.eventDetStatus);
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
                                    item.eventDetId.toString(), valueStatus);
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
                                return controller.deleteSprintTask(
                                    item.eventDetId.toString());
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
                      title: Text(item.eventDetId.toString()),
                      subtitle: Text(
                          "Nama Task : ${item.eventDetName}\nStory Point : ${item.storyPoint}\nTarget : ${item.target}\nStatus : ${controller.defaultItem.where((key) => key.value.toString() == item.eventDetStatus).first.label}"),
                      onTap: () async {
                        await Get.to(SprintTaskFormView(
                          item: item,
                          dropdownPList: controller.dropdownProject,
                          dropdownBList: controller.dropdownBacklog,
                          projectList: controller.listProject,
                        ));
                        controller.getAllSprintTask();
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Get.to(SprintTaskFormView(
            dropdownPList: controller.dropdownProject,
            dropdownBList: controller.dropdownBacklog,
            projectList: controller.listProject,
          ));
          controller.getAllSprintTask();
        },
      ),
    );
  }

  @override
  State<SprintTaskView> createState() => SprintTaskController();
}
