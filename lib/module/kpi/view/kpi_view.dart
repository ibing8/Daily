import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class KpiView extends StatefulWidget {
  const KpiView({Key? key}) : super(key: key);

  Widget build(context, KpiController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Key Performance Indicator"),
        actions: const [],
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 40.0,
          ),
          QLogoInside(), 
          const SizedBox(
              height: 20.0,
            ),
          Expanded(
            child: ListView.builder(
              itemCount: controller.kpi?.dataUser?.entries.length,
              padding: const EdgeInsets.all(10.0),
              physics: const ScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                var item = controller.kpi?.dataUser?.entries.elementAt(index);
                return Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.person,
                      color: Colors.green,
                      size: 50.0,
                    ),
                    title: Text("Name: ${item?.key}"),
                    subtitle: Text("Score: ${item?.value.totalTaskDone?.truncate()}%\nTotal Tasks: ${item?.value.totalTask}"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  State<KpiView> createState() => KpiController();
}
