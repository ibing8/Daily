import 'package:daily_apps/service/reports/report_export_service.dart';
import 'package:daily_apps/shared/util/dialog/confirmation_dialog_update.dart';
import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class SprintBacklogView extends StatefulWidget {
  const SprintBacklogView({Key? key}) : super(key: key);

  Widget build(context, SprintBacklogController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sprint Backlog"),
        actions: [
          ElevatedButton.icon(
            onPressed: () async {
              showLoading();
              await ReportExportService().exportReportBacklog();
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
      body: controller.backlog.isEmpty
          ? Center(
              child: Text("Looks like there’s no data yet. Why not add some?"),
            )
          : ListView.builder(
              itemCount: controller.backlog.length,
              padding: const EdgeInsets.all(10.0),
              physics: const ScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                var item = controller.backlog.elementAt(index);
                return QDismissible(
                  onDismiss: () =>
                      controller.deleteSprintBacklog(item.eventId.toString()),
                  child: Card(
                    child: ListTile(
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () async {
                              final result =
                                  await showConfirmationDialogUpdate(status: item.eventStatus);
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
                                    item.eventId.toString(), valueStatus);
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
                                return controller.deleteSprintBacklog(
                                    item.eventId.toString());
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
                      title: Text(item.eventId.toString()),
                      subtitle: Text(
                          "Project : ${item.sprintId}\nNama Backlog : ${item.eventName}\nStatus : ${controller.defaultItem.where((key) => key.value.toString() == item.eventStatus).first.label}"),
                      onTap: () async {
                        await Get.to(SprintBacklogFormView(
                          item: item,
                          dropdownList: controller.dropdown,
                          projectList: controller.listProject,
                        ));
                        controller.getAllSprintBacklog();
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Get.to(SprintBacklogFormView(
            dropdownList: controller.dropdown,
            projectList: controller.listProject,
          ));
          controller.getAllSprintBacklog();
        },
      ),
    );
  }

  @override
  State<SprintBacklogView> createState() => SprintBacklogController();
}
