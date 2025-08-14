import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class Profilepageprovider extends ChangeNotifier {
  String fullName = '';
  String phoneNumber = '';
  String location = '';
  String email = '';
  List<dynamic> educationList = [];
  List<dynamic> experienceList = [];
  List<dynamic> skillsList = [];
  List<dynamic> languagesList = [];
  bool isLoading = true;
  bool isEditing = false;
  String? editingSection;

  Future<void> fetchProfileData() async {
    final url =
        Uri.parse('https://13c4-49-205-252-212.ngrok-free.app/profileCard');

    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json', "userToken": "107"},
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        final profile = data['profileCard'];

        fullName = profile['fullName'] ?? '';
        email = profile['email'] ?? '';
        location = profile['location'] ?? '';
        phoneNumber = profile['phoneNumber'] ?? '';

        educationList = profile['educationTimelines'] ?? [];
        skillsList = profile['skills'] ?? [];
        languagesList = profile['languages'] ?? [];
        experienceList = profile['employmentTimelines'] ?? [];
      } else {
        print("Failed to load data");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void updateContactInfo(String phone, String email, String location) {
    this.phoneNumber = phone;
    this.email = email;
    this.location = location;
    notifyListeners();
  }

  bool isEditingContact = false;
  bool isEditingEducation = false;
  bool isEditingExperience = false;
  bool isEditingSkills = false;
  bool isEditingLanguages = false;

  void toggleEditing() {
    isEditing = !isEditing;
    notifyListeners();
  }

  void updateFullName(String name) {
    fullName = name;
    notifyListeners();
  }

  void toggleContactEdit() {
    isEditingContact = !isEditingContact;
    notifyListeners();
  }

  void toggleEducationEdit() {
    isEditingEducation = !isEditingEducation;
    notifyListeners();
  }

  void toggleExperienceEdit() {
    isEditingExperience = !isEditingExperience;
    notifyListeners();
  }

  void toggleSkillsEdit() {
    isEditingSkills = !isEditingSkills;
    notifyListeners();
  }

  void toggleLanguagesEdit() {
    isEditingLanguages = !isEditingLanguages;
    notifyListeners();
  }

  void deleteSkill(Map<String, dynamic> skill) {
    skillsList.remove(skill);
    notifyListeners();
  }

  void deleteLanguage(Map<String, dynamic> language) {
    languagesList.remove(language);
    notifyListeners();
  }

  //////////////////////to delete education/////////////////////////////////////

  Future<void> deleteEducation(Map<String, dynamic> educationItem) async {
    final timelineId = educationItem['timelineId'];
    final url =
        Uri.parse('https://13c4-49-205-252-212.ngrok-free.app/deleteItems');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', "userToken": "107"},
        body: jsonEncode({'timelineId': timelineId}),
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        educationList.removeWhere((item) => item['timelineId'] == timelineId);
        notifyListeners();
      } else {
        throw Exception('Failed to delete item');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  //////////////////////////To delete experience////////////////////////////////

  Future<void> deleteExperience(Map<String, dynamic> experienceItem) async {
    final timelineId = experienceItem['timelineId'];
    final url =
        Uri.parse('https://13c4-49-205-252-212.ngrok-free.app/deleteItems');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', "userToken": "107"},
        body: jsonEncode({'timelineId': timelineId}),
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        experienceList.removeWhere((item) => item['timelineId'] == timelineId);
        notifyListeners();
      } else {
        throw Exception('Failed to delete item');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  //////////////////////////to delete skill/////////////////////////////////////

  Future<void> deleteSkills(Map<String, dynamic> skill) async {
    final skillRelationId = skill['skillRelationId'];
    final url =
        Uri.parse('https://13c4-49-205-252-212.ngrok-free.app/deleteItems');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json', "userToken": "107"},
      body: jsonEncode({'skillRelationId': skillRelationId}),
    );
    print(skill);
    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      skillsList.remove(skill);
      notifyListeners();
    } else {
      throw Exception('Failed to delete skill');
    }
  }

  ///////////////////////////to delete language/////////////////////////////////

  Future<void> deleteLanguages(Map<String, dynamic> language) async {
    final languageId = language['languageId'];
    final response = await http.post(
      Uri.parse('https://13c4-49-205-252-212.ngrok-free.app/deleteItems'),
      headers: {'Content-Type': 'application/json', "userToken": "107"},
      body: jsonEncode({'timelineId': languageId}),
    );
    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      languagesList.remove(language);
      notifyListeners();
    } else {
      throw Exception('Failed to delete language');
    }
  }

  ////////////////////////to save changed name//////////////////////////////////

  Future<void> updateFullNameUser(String name) async {
    fullName = name;
    notifyListeners();

    final response = await http.post(
      Uri.parse('https://13c4-49-205-252-212.ngrok-free.app/updateProfile'),
      headers: {
        'Content-Type': 'application/json',
        'userToken': '107',
      },
      body: jsonEncode({'fullName': name}),
    );
    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    try {
      if (response.statusCode == 200) {
        print('Name updated successfully');
      } else {
        throw Exception(
            'Failed to update name. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('Error updating name: $e');
      rethrow;
    }
  }

  ////////////////////////update full contact info//////////////////////////////

  Future<void> updateProfile({
    required String phone,
    required String email,
    required String location,
  }) async {
    phoneNumber = phone;
    this.email = email;
    this.location = location;
    notifyListeners();

    final response = await http.post(
      Uri.parse('https://13c4-49-205-252-212.ngrok-free.app/updateProfile'),
      headers: {
        'Content-Type': 'application/json',
        'userToken': '107',
      },
      body: jsonEncode({
        'phoneNumber': phone,
        'email': email,
        'location': location,
      }),
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode != 200) {
      throw Exception('Failed to update profile');
    }
  }
}
