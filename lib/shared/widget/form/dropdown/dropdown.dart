import 'package:flutter/material.dart';
import 'package:daily_apps/model/dropdown.dart';

class QDropdownField extends StatefulWidget {
  const QDropdownField({
    required this.label,
    required this.items,
    required this.onChanged,
    super.key,
    this.value,
    this.validator,
    this.emptyMode = true,
    this.enabled = true,
    this.dynamicValue = false,
    this.hint,
    this.helper,
  });
  final String label;
  final String? hint;
  final String? helper;
  final List<DropdownModel> items;
  final String? Function(Map<String, dynamic>? value)? validator;
  final dynamic value;
  final bool emptyMode;
  final bool enabled;
  final bool dynamicValue;
  final Function(dynamic value, String? label) onChanged;

  @override
  State<QDropdownField> createState() => _QDropdownFieldState();
}

class _QDropdownFieldState extends State<QDropdownField> {
  late List<DropdownModel> items;
  DropdownModel? selectedValue;

  @override
  void initState() {
    super.initState();

    items = [];
    if (widget.emptyMode) {
      items.add(DropdownModel(label: "-", value: 0));
      selectedValue = items.first;
    }

    for (final item in widget.items) {
      items.add(item);
    }

    final values = widget.items.where((i) => i.value == widget.value).toList();
    if (values.isNotEmpty) {
      selectedValue = values.first;
    }
  }

  DropdownModel? get currentValue {
    if (widget.emptyMode) {
      if (widget.dynamicValue && items.length <= 1) {
        if (widget.items.length > 0) {
          for (final item in widget.items) {
            items.add(item);
          }
        }
        if (widget.items.length == 0) {
          items.clear();
          items.add(DropdownModel(label: "-", value: 0));
        }
      }

      final selectedValueExists =
          items.any((i) => i.value == selectedValue?.value);
      if (selectedValueExists) {
        return items.firstWhere((i) => i.value == selectedValue?.value);
      }

      return DropdownModel(label: "-", value: 0);
    }
    return items.first;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      child: FormField(
        initialValue: false,
        validator: (value) {
          if (widget.validator != null) {
            if (widget.emptyMode && selectedValue?.value == 0) {
              return widget.validator!(null);
            }
            return widget.validator!(selectedValue?.toMap());
          }
          return null;
        },
        builder: (FormFieldState<bool> field) {
          return InputDecorator(
            decoration: InputDecoration(
              enabled: widget.enabled,
              labelText: widget.label,
              errorText: field.errorText,
              helperText: widget.hint,
            ),
            child: DropdownButtonHideUnderline(
              child: ButtonTheme(
                child: SizedBox(
                  height: 20,
                  child: DropdownButton<DropdownModel>(
                    disabledHint: Text(currentValue!.label.toString()),
                    isExpanded: true,
                    value: currentValue,
                    icon: Icon(
                      Icons.arrow_drop_down_outlined,
                      size: 24,
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ),
                    iconSize: 16,
                    elevation: 16,
                    style: TextStyle(
                      fontSize:
                          Theme.of(context).textTheme.bodyMedium!.fontSize,
                      fontFamily:
                          Theme.of(context).textTheme.bodyMedium!.fontFamily,
                      color: Theme.of(context).textTheme.bodyMedium!.color,
                    ),
                    underline: Container(
                      height: 0,
                      color: Colors.grey[300],
                    ),
                    onChanged: widget.enabled
                        ? (DropdownModel? newValue) {
                            if (widget.emptyMode && newValue?.value == 0) {
                              selectedValue =
                                  DropdownModel(label: "-", value: 0);
                            } else {
                              selectedValue = widget.items.length == 0 ? currentValue : newValue;
                            }

                            final label = selectedValue!.label;
                            final value = selectedValue!.value;
                            widget.onChanged(value, label);
                            setState(() {});
                          }
                        : null,
                    items: List.generate(
                      items.length,
                      (index) {
                        final item = items[index];
                        return DropdownMenuItem<DropdownModel>(
                          enabled: widget.enabled,
                          value: item,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(),
                            child: Text(
                              item.label.toString(),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
