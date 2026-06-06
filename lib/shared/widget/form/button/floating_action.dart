import 'package:flutter/material.dart';
import 'package:daily_apps/shared/util/tap_handler/tap_handler.dart';

Widget FloatingAction({
  required Function onPressed,
}) {
  return FloatingActionButton(
    heroTag: UniqueKey(),
    onPressed: () {
      if (tapProtected) return;
      onPressed();
    },
    child: const Icon(Icons.add),
  );
}
