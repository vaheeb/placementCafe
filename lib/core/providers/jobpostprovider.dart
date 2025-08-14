import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Jobpostprovider extends ChangeNotifier {
  // Post type
  String? _postjobtype = 'Select a PostType';
  String? get postType => _postjobtype;

  // Post mode
  String? _postMode = 'Select a Post Mode';
  String? get postMode => _postMode;

  // Validators
  final RegExp _validCharacters = RegExp(r'^[a-zA-Z0-9\s]+$');
  final RegExp _validEmail = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final RegExp _validLocations = RegExp(r'^[a-zA-Z0-9\s]+$');
  final RegExp validcompanyName = RegExp(r'^[a-zA-Z0-9_&\s]+$');
  final RegExp _onlyNumbers = RegExp(r'^\d+$');

  void setpostMode(String? newMode) {
    _postMode = newMode;
    notifyListeners();
  }

  void setpostType(String? newType) {
    _postjobtype = newType;
    notifyListeners();
  }

//jobtitle
  String? validateCharacters(String value) {
    if (value.isEmpty) {
      return 'This field cannot be empty.';
    } else if (value.length < 2) {
      return 'Location must have at least 2 characters.';
    } else if (!_validCharacters.hasMatch(value)) {
      return "Only characters are allowed.";
    }
    return null;
  }

//mode
  String? validatepostMode(String? value) {
    if (value == null || value == 'Select a Post Mode') {
      return 'Please select a post mode.';
    }
    return null;
  }

//type
  String? validateposttype(String? value) {
    if (value == null || value == 'Select a PostType') {
      return 'Please select a post type.';
    }
    return null;
  }

  //company name
  String? validateCompanyName(String value) {
    if (value.isEmpty) {
      return 'Company name cannot be empty.';
    } else if (value.length < 2) {
      return 'Company name must have at least 2 characters.';
    } else if (!validcompanyName.hasMatch(value)) {
      return 'Company name can only contain letters and spaces.';
    }
    return null;
  }

//locations
  String? validateLocation(String value) {
    if (value.isEmpty) {
      return 'Location cannot be empty.';
    } else if (value.length < 2) {
      return 'Location must have at least 2 characters.';
    } else if (!_validLocations.hasMatch(value)) {
      return 'Location can only contain letters, numbers, and spaces.';
    }
    return null;
  }

  //min
  String? validateMin(String value) {
    if (value.isEmpty) {
      return 'Minimum value cannot be empty.';
    } else if (!_onlyNumbers.hasMatch(value)) {
      return 'Only numbers are allowed.';
    }
    return null;
  }

  //max
  String? validateMax(String value) {
    if (value.isEmpty) {
      return 'Maximum value cannot be empty.';
    } else if (!_onlyNumbers.hasMatch(value)) {
      return 'Only numbers are allowed.';
    }
    return null;
  }
//    String? validateMinMax(String min, String max) {
//     if (min.isEmpty || max.isEmpty) return null; // Already handled individually

//     final int minValue = int.tryParse(min) ?? 0;
//     final int maxValue = int.tryParse(max) ?? 0;

//     if (minValue > maxValue) {
//       return 'Minimum value cannot be greater than maximum value.';
//     }
//     return null;
//   }
// }

//email
  String? validateEmail(String value) {
    if (value.isEmpty) {
      return 'Email cannot be empty.';
    } else if (!_validEmail.hasMatch(value)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  // API
  Future<bool> submitJobPost({
    required String title,
    required String companyName,
    required String location,
    required String email,
    required String minSalary,
    required String maxSalary,
  }) async {
    final url = Uri.parse('https://your-api-endpoint.com/submit-job');

    final body = {
      'title': title,
      'company_name': companyName,
      'location': location,
      'email': email,
      'min_salary': minSalary,
      'max_salary': maxSalary,
      'post_type': _postjobtype,
      'post_mode': _postMode,
    };

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        print('Job post submitted successfully.');
        return true;
      } else {
        print('Failed to submit job post: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Error submitting job post: $e');
      return false;
    }
  }
}
