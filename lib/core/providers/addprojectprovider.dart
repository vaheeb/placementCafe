import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddProjectProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  //validators

  final TextEditingController projectName = TextEditingController();
  final TextEditingController clientName = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController Role = TextEditingController();
  final TextEditingController start = TextEditingController();
  final TextEditingController end = TextEditingController();

  String projectStatus = 'Finished'; // Default value
  String teamSize = 'Select a Size'; // Default value

  final List<String> teamSizeOptions = [
    "Select a Size",
    "1-5",
    "6-10",
    "11-20",
    "21+",
  ];
  //regular expression for validation

  final RegExp _validRole = RegExp(r'^[a-zA-Z\s]+$');
  final RegExp validDateFormat = RegExp(r'^[0-9/\\-]+$');

  // Validation methods

  //project name
  String? validateProjectName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Project Name cannot be empty.';
    }
    return null;
  }

//client name
  String? validateClientName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Client Name cannot be empty.';
    }
    return null;
  }

//date start
  String? validatestart(String? value) {
    if (value == null || value.isEmpty) {
      return 'Start year cannot be empty.';
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'Start year must be in YYYY format.';
    }
    return null;
  }

//date end
  String? validateend(String? value) {
    if (value == null || value.isEmpty) {
      return 'End year cannot be empty.';
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'End year must be in YYYY format.';
    } else if (int.parse(value) < int.parse(start.text)) {
      return 'End year must be greater than start year.';
    }
    return null;
  }

  String? validateteamSizeOptions(String? value) {
    if (value == null || value == 'Select a Size') {
      return 'Select your Team Size';
    }
    return null;
  }

  String? validateRole(String? value) {
    if (value == null || value.isEmpty) {
      return 'Role cannot be empty.';
    } else if (!_validRole.hasMatch(value)) {
      return 'Role can only contain letters and spaces.';
    }
    return null;
  }

  // Setter methods
  void setProjectStatus(String value) {
    projectStatus = value;
    notifyListeners();
  }

  void setTeamSize(String value) {
    teamSize = value;
    notifyListeners();
  }

  void clearFields() {}
  // API
  Future<bool> submitProject() async {
    final url = Uri.parse('https://your-api-endpoint.com/add-project');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: {
          "project_name": projectName.text.trim(),
          "client_name": clientName.text.trim(),
          "description": description.text.trim(),
          "role": Role.text.trim(),
          "start_date": start.text.trim(),
          "end_date": end.text.trim(),
          "project_status": projectStatus,
          "team_size": teamSize,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        clearFields();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("API error: $e");
      return false;
    }
  }
}
