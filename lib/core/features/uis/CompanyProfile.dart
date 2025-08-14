import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:placementcafe/core/providers/screen2provider.dart';

class CompanyProfile extends StatefulWidget {
  final Map<String, dynamic> companyData;

  const CompanyProfile({super.key, required this.companyData});

  @override
  State<CompanyProfile> createState() => _CompanyProfileState();
}

class _CompanyProfileState extends State<CompanyProfile> {
  List<dynamic> jobs = [];

  void _fetchJobs() async {
    final orgId = widget.companyData['orgId'];
    if (orgId == null) return;

    final provider = Provider.of<Screen2provider>(context, listen: false);
    final fetchedJobs = await provider.fetchJobsByOrgId(orgId.toString());

    setState(() {
      jobs = fetchedJobs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(widget.companyData['orgName'] ?? 'Company Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company Name
            Text(
              widget.companyData['orgName'] ?? 'Unknown Company',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Tagline
            Text(
              widget.companyData['tagline'] ?? 'No tagline available',
              style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),

            // Industry
            Row(
              children: [
                const Icon(Icons.business, color: Colors.grey),
                const SizedBox(width: 6),
                Text(widget.companyData['industry'] ?? 'Unknown Industry'),
              ],
            ),
            const SizedBox(height: 8),

            // Organization Type
            Row(children: [
              const Icon(Icons.location_city, color: Colors.grey),
              const SizedBox(width: 6),
              Text(widget.companyData['orgType'] ?? ''),
            ]),
            const SizedBox(height: 20),

            // Description
            const Text(
              "About the Company",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.companyData['description'] ?? 'No description available.',
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 20),

            // View Jobs Button
            ElevatedButton.icon(
              onPressed: _fetchJobs,
              icon: const Icon(Icons.work_outline),
              label: const Text("View Jobs"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 20),

            // Job Listings
            if (jobs.isNotEmpty) ...[
              const Text(
                "Open Positions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...jobs.map<Widget>((job) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(job['title'] ?? 'Untitled Job'),
                    subtitle: Text(job['location'] ?? 'No location'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {},
                  ),
                );
              }).toList(),
            ],
          ],
        ),
      ),
    );
  }
}
