import 'package:flutter/material.dart';
import 'package:placementcafe/core/features/uis/Loginui.dart';
import 'package:placementcafe/core/features/uis/profileupdate.dart';
import 'package:placementcafe/core/features/uis/CompanyProfile.dart';

class TopCompanyCard extends StatelessWidget {
  final String organizationName;
  final String industry;
  final String tagline;
  final VoidCallback viewJobs;
  final String logoUrl;

  const TopCompanyCard({
    super.key,
    required this.organizationName,
    required this.industry,
    required this.tagline,
    required this.viewJobs,
    required this.logoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: viewJobs, // Navigate when the card is tapped
      child: Container(
        width: 170,
        height: 220,
        child: Card(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Top Center Profile Logo
                Center(
                  child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.blue[100],
                      child: ClipOval(
                        child: Image.network(
                          logoUrl,
                          fit: BoxFit.cover,
                          width: 60,
                          height: 60,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.business,
                            size: 30,
                            color: Colors.black,
                          ),
                        ),
                      )),
                ),
                const SizedBox(height: 10),

                // Org Name
                Text(
                  organizationName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),

                // Industry
                Text(
                  industry,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),

                // Tagline

                Expanded(
                  child: Text(
                    tagline,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                  ),
                ),

                // View Jobs Button
                Align(
                  alignment: Alignment.center,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Loginui(), // Pass only the orgId
                        ),
                      );
                    },
                    icon: const Icon(Icons.work_outline),
                    label: const Text('View Jobs'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      textStyle: const TextStyle(fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
