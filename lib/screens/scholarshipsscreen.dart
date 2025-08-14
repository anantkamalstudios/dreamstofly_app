import 'package:flutter/material.dart';

class ScholarshipsScreen extends StatelessWidget {
  const ScholarshipsScreen({super.key});

  final List<String> scholarships = const [
    "National Scholarship Portal (NSP)",
    "MHRD Scholarships",
    "Prime Minister's Scholarship Scheme",
    "Post Matric Scholarship",
    "AICTE Pragati & Saksham",
    "State Government Scholarships",
    "Merit-cum-Means Scholarships",
    "UGC Scholarships",
    "INSPIRE Scholarship",
    "Fulbright Scholarship"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAppBar(context, "Choose a Scholarship"),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search scholarships",
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.85),
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: scholarships.length,
                    separatorBuilder: (_, __) => const Divider(height: 0),
                    itemBuilder: (context, index) {
                      final scholarship = scholarships[index];
                      return ListTile(
                        title: Text(scholarship, style: const TextStyle(fontSize: 16)),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        tileColor: Colors.white.withOpacity(0.85),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        onTap: () {
                          // Next: Scholarship detail or location screen
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Reuse background & app bar
Widget _buildBackground() {
  return Container(
    decoration: const BoxDecoration(
      image: DecorationImage(
        image: AssetImage("assets/bg.webp"), // Your background image
        fit: BoxFit.cover,
      ),
    ),
  );
}

Widget _buildAppBar(BuildContext context, String title) {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),
        ),
      ],
    ),
  );
}
