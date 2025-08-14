import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Screen2provider extends ChangeNotifier {
  final searchController = TextEditingController();
  String? title;
  List<dynamic> searchJobList = []; // For searched jobs
  List<dynamic> topJobList = []; // For dashboard top jobs
  List<dynamic> companyList = []; // For top companies
  List<String> savedJobIds = []; // List to store saved job IDs
  List<String> appliesJobIds = []; // List to store applied job IDs
  List<String> notInterestedJobIds = [];
  List<dynamic> searchJobIds = [];
  List<dynamic> savedJobsList = []; // Store saved job cards
  bool showOnlySavedJobs = false; // Flag to control UI display

  bool showIncompleteBanner = true;

  void hideIncompleteProfileBanner() {
    showIncompleteBanner = false;
    notifyListeners();
  }

  bool isJobNotInterested(String jobPostId) {
    return notInterestedJobIds.contains(jobPostId);
  }

  void removeJobFromList(String jobPostId) {
    debugPrint("Trying to move job with ID: $jobPostId to the bottom");

    // Find job in topJobList
    final index = topJobList.indexWhere(
        (job) => job['jobPostId'].toString() == jobPostId.toString());

    if (index != -1) {
      final job = topJobList.removeAt(index); // remove from current position
      topJobList.add(job); // add to the end
      notInterestedJobIds.add(jobPostId);
    }

    // Do the same for searchJobList if needed
    final searchIndex = searchJobList.indexWhere(
        (job) => job['jobPostId'].toString() == jobPostId.toString());

    if (searchIndex != -1) {
      final job = searchJobList.removeAt(searchIndex);
      searchJobList.add(job);
    }

    notifyListeners();
  }

  // Fetching screen user data
  Future<void> screenUser(BuildContext context) async {
    final keyword = searchController.text.trim();

    if (keyword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a search keyword")),
      );
      return;
    }

    final url = Uri.parse(
        'https://f6b4d0c8dc1b.ngrok-free.app?keyword=$keyword');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        searchJobList = List.from(data['data'] ?? []);
        showOnlySavedJobs = false;
        title = 'search job';
        notifyListeners();
      } else {
        searchJobList = [];
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("${errorData['message'] ?? response.statusCode}")),
        );
        showOnlySavedJobs = false;
        notifyListeners();
      }
    } catch (e) {
      searchJobList = [];
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error fetching jobs: $e")),
      );
      showOnlySavedJobs = false;
      notifyListeners();
    }
  }

  // Fetching dashboard data
  Future<void> fetchDashboardData() async {
    final url =
        Uri.parse('https://f6b4d0c8dc1b.ngrok-free.app/dashboard');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        Map<String, dynamic> data = body['data'];
        print(data);
        companyList = List.from(data['organizations']);
        topJobList = List.from(data['jobPosts']);
        showOnlySavedJobs = false;
        notifyListeners();
      } else {
        companyList = [];
        topJobList = [];
        print('Error fetching dashboard data');
        showOnlySavedJobs = false;
        notifyListeners();
      }
    } catch (e) {
      companyList = [];
      topJobList = [];
      print('Error: $e');
      showOnlySavedJobs = false;
      notifyListeners();
    }
  }

  // Clear search results
  void clearSearchResults() {
    searchJobList = [];
    showOnlySavedJobs = false;
    notifyListeners();
  }

  // Save job functionality
  Future<void> saveJob(String jobPostId, int? saveStatus) async {
    final url =
        Uri.parse("https://f6b4d0c8dc1b.ngrok-free.app/manageJobs");
    late String action;

    if (saveStatus == 1) {
      action = "unsavejob";
    } else {
      action = "savejob";
    }

    print(action);
    print(jobPostId);

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', "userToken": "102"},
        body: jsonEncode({"action": action, "jobPostId": jobPostId}),
      );

      if (response.statusCode == 200) {
        print('Job saved successfully');
        if (!savedJobIds.contains(jobPostId)) {
          savedJobIds.add(jobPostId);
          await fetchDashboardData();
        }
      } else {
        print('Failed to save job: ${response.statusCode}');
      }
      print('response body: ${response.body}');
    } catch (e) {
      print('Error saving job: $e');
    }
  }

  // Check if job is saved
  bool isJobSaved(int? saveStatus) {
    print(saveStatus);
    return saveStatus == 1;
  }

  // Apply job functionality
  Future<void> applyJob(String jobPostId, BuildContext context) async {
    final url =
        Uri.parse("https://f6b4d0c8dc1b.ngrok-free.app/manageJobs");
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', "userToken": "108"},
        body: jsonEncode({"action": "applyjob", "jobPostId": jobPostId}),
      );

      final responseBody = jsonDecode(response.body);
      debugPrint("Apply job response: $responseBody");

      if (response.statusCode == 200) {
        final message = responseBody['message'] ?? 'Applied successfully';

        if (responseBody['status'] == 1) {
          // Already applied
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Already applied for this job")),
          );
        } else {
          // Newly applied
          if (!appliesJobIds.contains(jobPostId)) {
            appliesJobIds.add(jobPostId);
          }

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Job applied successfully")),
          );
          notifyListeners();
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("Failed to apply for job: ${response.statusCode}")),
        );
      }
    } catch (e) {
      debugPrint('Error applying job: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error applying job: $e")),
      );
    }
  }

  bool isJobApplied(String jobPostId) {
    return appliesJobIds.contains(jobPostId);
  }

  Future<void> savedViewJobs() async {
    final userToken = "102";
    final action = "savedJobs";
    final url = Uri.parse(
        "https://f6b4d0c8dc1b.ngrok-free.app/jobApplications?action=$action");

    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json', "userToken": userToken},
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        print(decoded);
        if (decoded['jobs'] != null) {
          searchJobList = List.from(decoded['jobs']);
          title = "Saved Jobs";
          showOnlySavedJobs = true;
          title = "Saved Jobs";
        } else {
          savedJobsList = [];
          showOnlySavedJobs = false;
        }

        notifyListeners();
      } else {
        print('Failed to fetch saved jobs: ${response.statusCode}');
        print('Response body: ${response.body}');
        showOnlySavedJobs = false;
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching saved jobs: $e');
      showOnlySavedJobs = false;
      notifyListeners();
    }
  }

  // Fetch jobs for a specific organization
  Future<List<dynamic>> fetchJobsByOrgId(String orgId) async {
    final url = Uri.parse(
        "https://f6b4d0c8dc1b.ngrok-free.app/jobPosts?orgId=$orgId");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        return List.from(decoded['data'] ?? []);
      } else {
        print('Failed to fetch org jobs: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error fetching org jobs: $e');
      return [];
    }
  }

  Future<void> markJobAsNotInterested(String jobPostId) async {
    final userToken = "101";
    final url =
        Uri.parse("https://f6b4d0c8dc1b.ngrok-free.app/manageJobs");

    final bool isAlreadyNotInterested = notInterestedJobIds.contains(jobPostId);
    final String action = isAlreadyNotInterested ? "Intrested" : "notIntrested";

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "userToken": userToken,
        },
        body: jsonEncode({
          "action": action,
          "jobPostId": jobPostId,
        }),
      );

      debugPrint('Status code: ${response.statusCode}');
      debugPrint('Response: ${response.body}');

      if (response.statusCode == 200) {
        if (isAlreadyNotInterested) {
          notInterestedJobIds.remove(jobPostId);
          debugPrint('Job unmarked as not interested');
        } else {
          removeJobFromList(jobPostId);
          debugPrint('Job marked as not interested');
        }
        notifyListeners();
      } else {
        debugPrint('Failed to update job interest: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }
}
