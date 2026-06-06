class DropdownModel {
  String? label;
  int? value;

  DropdownModel({required this.label, required this.value});

  Map<String, dynamic>toMap() {
    return {
      'label': label,
      'value': value,
    };
  }
}