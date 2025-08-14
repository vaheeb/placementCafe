import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UpdateProvider extends ChangeNotifier {
  String? _orgSize = 'Select a Size';
  String? get orgSize => _orgSize;

  void setOrgSize(String? newSize) {
    _orgSize = newSize;
    notifyListeners();
  }

  String? _orgType = 'Select a Type';
  String? get orgtype => _orgType;

  void setOrgType(String? newType) {
    _orgType = newType;
    notifyListeners();
  }

  String? validateindustry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your industry category';
    }

    final valid = RegExp(r'^[a-zA-Z0-9s\s&]+$');
    if (!valid.hasMatch(value)) {
      return "Only letters, spaces, and '&' are allowed.";
    }
    return null;
  }

  String? validatesize(String? value) {
    if (value == null || value == 'Select a Size') {
      return 'Please select an Organisation Size';
    }
    return null;
  }

  String? validatetype(String? value) {
    if (value == null || value == 'Select a Type') {
      return 'Please select an Organisation Type';
    }
    return null;
  }

  Future<void> submitOrgDetails(String industry) async {
    final url = Uri.parse('https://your-api-endpoint.com/update');

    final body = {
      'industry': industry,
      'org_size': _orgSize,
      'org_type': _orgType,
    };

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        // Success
        print('Organization details updated successfully.');
      } else {
        // Server error
        print('Failed to update details: ${response.statusCode}');
      }
    } catch (e) {
      // Network or parsing error
      print('Error submitting details: $e');
    }
  }
}
