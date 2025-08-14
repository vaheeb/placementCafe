import 'package:flutter/material.dart';

class JobProfile extends StatelessWidget {
  final Map<String, dynamic> jobData;

  const JobProfile({super.key, required this.jobData});

  @override
  Widget build(BuildContext context) {
    final jobs = jobData['jobs'] ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(jobData[''] ?? 'Job Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company Name
            Text(
              jobData['jobTitle'] ??
                  // jobData['orgName'] ??
                  'unknow title',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Tagline
            Text(
              jobData['organization']?['tagline'] ?? 'No tagline available',
              style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),

            // Industry
            Row(
              children: [
                const Icon(Icons.business, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                    jobData['organization']?['industry'] ?? 'Unknown Industry'),
              ],
            ),
            const SizedBox(height: 8),

            // Location
            Row(children: [
              Icon(Icons.location_city, color: Colors.grey),
              const SizedBox(width: 6),
              Text(jobData['location'] ?? 'Unknown Location'),
            ]),

            const SizedBox(height: 20),

            // Company Description
            const Text(
              "About the Company",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              jobData['organization']['description'] ??
                  'No description available.',
              style: const TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 24),

            // Job Listings (optional)
            if (jobs.isNotEmpty)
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
        ),
      ),
    );
  }
}
