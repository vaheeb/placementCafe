import 'package:flutter/material.dart';
import 'package:placementcafe/core/features/uis/JobProfile.dart';
import 'package:placementcafe/core/features/uis/profileupdate.dart';
import 'package:placementcafe/core/widgets/CompanyCard.dart';
import 'package:placementcafe/core/widgets/JobCard.dart';
import 'package:placementcafe/core/providers/screen2provider.dart';
import 'package:provider/provider.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'CompanyProfile.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      Provider.of<Screen2provider>(context, listen: false).fetchDashboardData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Screen2provider>(context);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 10, 23, 74),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: _selectedIndex == 0
            ? Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (provider.searchController.text.isEmpty)
                      const Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Search',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    Row(
                      children: [
                        const Icon(Icons.search, color: Colors.black),
                        Expanded(
                          child: TextField(
                            controller: provider.searchController,
                            style: const TextStyle(color: Colors.black),
                            cursorColor: Colors.black,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                            ),
                            onChanged: (value) {
                              provider.notifyListeners();
                              if (value.isEmpty) {
                                provider.searchController.clear();
                                provider.clearSearchResults();
                              }
                            },
                            onSubmitted: (value) {
                              provider.screenUser(context);
                              provider.searchController.clear();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            : Text(
                _selectedIndex == 1
                    ? "Add"
                    : _selectedIndex == 2
                        ? "Saved Jobs"
                        : "Profile",
                style: const TextStyle(color: Colors.white),
              ),
        actions: [
          IconButton(
            icon:
                const Icon(Icons.notifications, size: 30, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        width: 270,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.black,
                      child: Icon(Icons.person, size: 50, color: Colors.white),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Aju",
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                      Text("aju@email.com",
                          style: TextStyle(fontSize: 16, color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bookmark_outlined, color: Colors.black),
              title: const Text("Saved Jobs"),
              onTap: () {
                provider.savedViewJobs();
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.black),
              title: const Text("Settings"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.black),
              title: const Text("About Us"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.black),
              title: const Text("Logout"),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: _buildBody(provider),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: SalomonBottomBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Home"),
              selectedColor: Colors.blueAccent,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.add),
              title: const Text("Add"),
              selectedColor: Colors.blueAccent,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.bookmark),
              title: const Text("Saved"),
              selectedColor: Colors.blueAccent,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.blueAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(Screen2provider provider) {
    if (_selectedIndex == 1) {
      return const Center(
        child: Text("Add Screen ", style: TextStyle(color: Colors.white)),
      );
    } else if (_selectedIndex == 2) {
      return const Center(
        child: Text("Saved Jobs ", style: TextStyle(color: Colors.white)),
      );
    } else if (_selectedIndex == 3) {
      return const Center(
        child: Text("Profile Screen ", style: TextStyle(color: Colors.white)),
      );
    }

    // Default: Home Screen
    final displayedJobs = provider.searchJobList.isNotEmpty
        ? provider.searchJobList
        : provider.topJobList;

    String sectionTitle = 'Top Jobs';
    if (provider.searchJobList.isNotEmpty) {
      sectionTitle = provider.title!;
    }
// alert message
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!provider.showOnlySavedJobs && provider.showIncompleteBanner)
            MaterialBanner(
              backgroundColor: Colors.amber.shade100,
              content: const Text(
                'Your profile is incomplete. Tap to complete it.',
                style: TextStyle(color: Colors.black87),
              ),
              leading:
                  const Icon(Icons.warning_amber_rounded, color: Colors.orange),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => ProfileUpdate()));
                  },
                  child: const Text("Complete Now"),
                ),
                TextButton(
                  onPressed: () {
                    provider.hideIncompleteProfileBanner();
                  },
                  child: const Text("Dismiss"),
                ),
              ],
            ),
          if (provider.companyList.isNotEmpty && !provider.showOnlySavedJobs)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Top Companies',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: provider.companyList.map((company) {
                        return TopCompanyCard(
                          organizationName:
                              (company['orgName'] ?? 'Unknown Company')
                                  .toString(),
                          industry: (company['industry'] ?? 'Unknown Industry')
                              .toString(),
                          tagline:
                              (company['tagline'] ?? 'No tagline available')
                                  .toString(),
                          logoUrl: (company['logoUrl'] ?? '').toString(),
                          viewJobs: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    CompanyProfile(companyData: company),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          if (displayedJobs.isNotEmpty && !provider.showOnlySavedJobs)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sectionTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: displayedJobs.map((job) {
                      return TopJobCard(
                        jobTitle: (job['jobTitle'] ?? 'No Title').toString(),
                        orgName: job['organization']?['orgName'] ??
                            job['orgName'] ??
                            'No Company',
                        workMode:
                            (job['workMode'] ?? 'Not specified').toString(),
                        description:
                            (job['description'] ?? 'No description available')
                                .toString(),
                        location: (job['location'] ?? 'No Location').toString(),
                        logoUrl:
                            (job['organization']?['logoUrl'] ?? '').toString(),
                        rating: double.parse((job['rating'] ?? 0.0)
                            .toDouble()
                            .toStringAsFixed(2)),
                        onSave: () {
                          provider.saveJob(job['jobPostId'].toString(),
                              job['saveStatus'] as int?);
                        },
                        isSaved: provider.isJobSaved(job['saveStatus'] as int?),
                        onApply: () {
                          provider.applyJob(
                              job['jobPostId'].toString(), context);
                        },
                        isApply:
                            provider.isJobApplied(job['jobPostId'].toString()),
                        isNotInterested: provider
                            .isJobNotInterested(job['jobPostId'].toString()),
                        onNotInterested: () {
                          debugPrint(
                              "Not Interested List Accessed for Job ID: ${job['jobPostId']}");
                          provider.markJobAsNotInterested(
                              job['jobPostId'].toString());
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => JobProfile(jobData: job)),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
