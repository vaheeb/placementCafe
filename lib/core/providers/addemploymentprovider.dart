import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

final List<String> WorkType = ["Select an work type", "Full Time", "Part Time"];
final List<String> WorkMode = [
  "Select an work mode",
  "On Site",
  "Remote",
  "Hybrid"
];

class AddEmploymentProvider extends ChangeNotifier {
  final orgnamecontroller = TextEditingController();
  final designationcontroller = TextEditingController();
  final startyearcontroller = TextEditingController();
  final startmonthcontroller = TextEditingController();
  final endyearcontroller = TextEditingController();
  final endmonthcontroller = TextEditingController();
  final worktypecontroller = TextEditingController();
  final workmodecontroller = TextEditingController();
  final jobdescriptioncontroller = TextEditingController();

  String? _WorkType = "Select an work type";
  String? get WorkType => _WorkType;
  void setWorkType(String? newWorkType) {
    _WorkType = newWorkType;
    notifyListeners();
  }

  String? _WorkMode = "Select an work mode";
  String? get WorkMode => _WorkMode;
  void setWorkMode(String? newWorkMode) {
    _WorkMode = newWorkMode;
    notifyListeners();
  }

  String? validateOrgName(String? value) {
    value = value?.trim();
    if (value == null || value.isEmpty) {
      return 'Please enter org name';
    } else if (value.length < 2) {
      return 'Org name must be at least 2 characters long';
    } else if (!RegExp(r'^[a-zA-Z0-9 ]+$').hasMatch(value)) {
      return '';
    }

    return null;
  }

  String? validateDesignation(String? value) {
    value = value?.trim();
    if (value == null || value.isEmpty) {
      return 'Please enter Designation';
    } else if (value.length < 2) {
      return 'Org name must be at least 2 characters long';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
      return 'Only letters allowed';
    }

    return null;
  }

  String? validateStartYear(String? value) {
    value = value?.trim();
    if (value == null || value.isEmpty) {
      return 'Please enter the year';
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'Enter a valid 4-digit year';
    }
    return null;
  }

  String? validateStartMonth(String? value) {
    final month = int.tryParse(value ?? '');
    if (month == null || month < 1 || month > 12) {
      return "Enter valid start month (1-12)";
    }
    return null;
  }

  String? validateEndYear(String? value) {
    value = value?.trim();
    final startValue = startyearcontroller.text.trim();

    if (value == null || value.isEmpty) {
      return 'Please enter the year';
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'Enter a valid 4-digit year';
    } else if (!RegExp(r'^\d{4}$').hasMatch(startValue)) {
      return 'Enter a valid start year first';
    } else {
      int endYear = int.parse(value);
      int startYear = int.parse(startValue);

      if (endYear < startYear) {
        return 'End year cannot be before start year';
      }
    }
    return null;
  }

  String? validateEndMonth(String? value) {
    final month = int.tryParse(value ?? '');
    if (month == null || month < 1 || month > 12) {
      return "Enter valid start month (1-12)";
    }
    return null;
  }

  String? validateWorkType(String? value) {
    value = value?.trim();
    if (value == null || value == 'Select an work type') {
      return 'Please select a field';
    }
    return null;
  }

  String? validatWorkMode(String? value) {
    value = value?.trim();
    if (value == null || value == 'Select an work mode') {
      return 'Please select a field';
    }
    return null;
  }

  void clearFields() {
    orgnamecontroller.clear();
    designationcontroller.clear();
    startyearcontroller.clear();
    startmonthcontroller.clear();
    endyearcontroller.clear();
    endmonthcontroller.clear();
    worktypecontroller.clear();
    workmodecontroller.clear();
    jobdescriptioncontroller.clear();
  }

  Future<void> employmentProvider(BuildContext context) async {
    final url =
        Uri.parse('https://2d4e-49-205-249-83.ngrok-free.app/updateProfile');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', 'userToken': '107'},
        body: jsonEncode({
          'organizationTitle': orgnamecontroller.text.trim(),
          'designationTitle': designationcontroller.text.trim(),
          'startYear': startyearcontroller.text.trim(),
          'startMonth': startmonthcontroller.text.trim(),
          'endYear': endyearcontroller.text.trim(),
          'endMonth': endmonthcontroller.text.trim(),
          'workingType': getWorkType(),
          'locationType': getWorkMode(),
        }),
      );
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Registration Successfull")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registration Failed:${response.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("An error occured:$e")),
      );
    }
  }

  int getWorkType() {
    if (_WorkType == "Full Time") return 1;
    if (_WorkType == "Part Time") return 2;
    return 0;
  }

  int getWorkMode() {
    if (_WorkMode == "On Site") return 1;
    if (_WorkMode == "Remote") return 2;
    if (_WorkMode == "Hybrid") return 3;
    return 0;
  }
}
