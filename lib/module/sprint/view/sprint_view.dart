import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

class SprintView extends StatefulWidget {
  const SprintView({Key? key}) : super(key: key);

  Widget build(context, SprintController controller) {
    controller.view = this;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sprint"),
        actions: const [],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 40.0,
            ),
            QLogoInside(),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  const SizedBox(
                    height: 60.0,
                  ),
                  ListItem(
                    prefixIcon: Icons.event,
                    label: "Sprint Project",
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SprintProjectView()));
                    },
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  ListItem(
                    prefixIcon: Icons.sticky_note_2,
                    label: "Sprint Backlog",
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SprintBacklogView()));
                    },
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  ListItem(
                    prefixIcon: Icons.sticky_note_2_outlined,
                    label: "Sprint Task",
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => SprintTaskView()));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  State<SprintView> createState() => SprintController();
}
