import 'package:daily_apps/model/dropdown.dart';
import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';

Future<Map<String, dynamic>> showConfirmationDialogUpdate({
  String? status,
}) async {
  var confirm = false;
  int valueStatus = status == '0'
      ? 1
      : status == '1'
          ? 2
          : status == '2'
              ? 3
              : status == '3'
                  ? 4
                  : 0;
  List<DropdownModel> defaultItem = [
    new DropdownModel(label: 'To Do', value: 1),
    new DropdownModel(label: 'In Progress', value: 2),
    new DropdownModel(label: 'Done', value: 3),
    new DropdownModel(label: 'Drop', value: 4),
  ];
  List<DropdownModel> finalItem =
      defaultItem.where((item) => item.value != valueStatus).toList();
  var result = 0;

  await showDialog<void>(
    context: globalContext,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(
          'Are you sure you want to update status this item?'.tr,
          style: TextStyle(
            color: primaryColor,
          ),
        ),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              const SizedBox(
                height: 12,
              ),
              QDropdownField(
                  label: 'Status',
                  validator: Validator.required,
                  items: finalItem,
                  onChanged: (value, label) {
                    result = value;
                  }),
              const SizedBox(
                height: 12,
              ),
              Row(
                children: [
                  Expanded(
                    child: QButton(
                      label: 'No'.tr,
                      size: sm,
                      color: disabledColor,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: QButton(
                      label: 'Yes'.tr,
                      size: sm,
                      onPressed: () {
                        confirm = true;
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );

  return confirm ? Future.value({'status': result, 'confirm': confirm}) : Future.value({'status': result, 'confirm': confirm});
}
