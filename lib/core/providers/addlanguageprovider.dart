import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

final List<String> Proficiency = [
  "Select an proficiency",
  "Beginner",
  "Proficient",
  "Expert",
];

class LanguageEntry {
  final TextEditingController languageController = TextEditingController();
  String proficiency = "Select an proficiency";

  String? validateLanguage() {
    final value = languageController.text.trim();
    if (value.isEmpty) return 'Please enter language';
    if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value))
      return 'Only alphabets are allowed';
    if (value.length < 2) return 'Language must be at least 2 characters long';
    return null;
  }

  String? validateProficiency() {
    if (proficiency == "Select an proficiency") return 'Please select a field';
    return null;
  }

  int getProficiencyIndex() {
    if (proficiency == "Beginner") return 1;
    if (proficiency == "Proficient") return 2;
    if (proficiency == "Expert") return 3;
    return 0;
  }

  void dispose() {
    languageController.dispose();
  }
}

class Addlanguageprovider extends ChangeNotifier {
  List<LanguageEntry> languageList = [LanguageEntry()];

  void addLanguageField() {
    languageList.add(LanguageEntry());
    notifyListeners();
  }

  void updateProficiency(int index, String value) {
    languageList[index].proficiency = value;
    notifyListeners();
  }

  bool validateAll() {
    for (var entry in languageList) {
      if (entry.validateLanguage() != null ||
          entry.validateProficiency() != null) {
        return false;
      }
    }
    return true;
  }

  Future<void> languageProvider(BuildContext context) async {
    final url =
        Uri.parse('https://9a4a-49-205-255-74.ngrok-free.app/updateProfile');

    final List<Map<String, dynamic>> provider = languageList.map((entry) {
      return {
        'language': entry.languageController.text.trim().toUpperCase(),
        'proficiency': entry.getProficiencyIndex(),
      };
    }).toList();

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', 'userToken': '101'},
        body: jsonEncode({'languages': provider}),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Registration Successful")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registration Failed: ${response.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("An error occurred: $e")),
      );
    }
  }

  void disposeControllers() {
    for (var entry in languageList) {
      entry.dispose();
    }
  }
}
