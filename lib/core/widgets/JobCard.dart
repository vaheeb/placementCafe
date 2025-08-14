import 'package:flutter/material.dart';

class TopJobCard extends StatelessWidget {
  final String jobTitle;
  final String workMode;
  final String location;
  final String description;
  final String orgName;
  final VoidCallback onSave;
  final VoidCallback onApply;
  final VoidCallback onNotInterested;
  final bool isNotInterested;
  final double rating;
  final bool isSaved;
  final bool isApply;
  final String logoUrl;
  final VoidCallback onTap;

  const TopJobCard({
    required this.jobTitle,
    required this.workMode,
    required this.location,
    required this.description,
    required this.orgName,
    required this.onSave,
    required this.isSaved,
    required this.onApply,
    required this.isApply,
    required this.rating,
    required this.onNotInterested,
    required this.isNotInterested,
    required this.onTap,
    required this.logoUrl,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 180,
        child: Card(
          color: Colors.grey[100],
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Job info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            jobTitle,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            workMode,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                            ),
                          ),
                          Text(
                            location,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                            ),
                          ),
                          Text(
                            description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            orgName,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Logo and Rating
                    // Logo and Rating
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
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
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(
                                  Icons.business,
                                  size: 30,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Rating: $rating',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton.icon(
                      onPressed: onSave,
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                        size: 18,
                      ),
                      label: Text(isSaved ? 'Saved' : 'Save'),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(),
                        padding: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 8),
                        fixedSize: const Size(100, 36),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: onApply,
                      icon: Icon(
                        isApply
                            ? Icons.check_circle_outline
                            : Icons.send_rounded,
                        size: 18,
                      ),
                      label: Text(isApply ? 'Applied' : 'Apply'),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(),
                        padding: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 8),
                        fixedSize: const Size(100, 36),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: onNotInterested,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(),
                        padding: const EdgeInsets.all(6),
                        fixedSize: const Size(80, 36),
                      ),
                      child: Icon(
                        isNotInterested
                            ? Icons.thumb_down
                            : Icons.thumb_down_alt_outlined,
                        size: 20,
                        color: isNotInterested ? Colors.red : Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
