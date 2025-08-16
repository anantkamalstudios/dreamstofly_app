



import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  final List<String> trendingSearches = [
    "MBA Colleges",
    "Engineering",
    "B.Tech Online",
    "Top Universities",
    "Medical Colleges",
  ];

  final List<String> suggestions = [
    "IGNOU University",
    "Chandigarh University",
    "Amity Online",
    "Delhi University",
    "Jain Online",
  ];

  final List<Map<String, dynamic>> goals = [
    {"title": "Engineering", "icon": Icons.engineering},
    {"title": "Management", "icon": Icons.business_center},
    {"title": "Medical", "icon": Icons.local_hospital},
    {"title": "Law", "icon": Icons.gavel},
    {"title": "Arts", "icon": Icons.palette},
    {"title": "Science", "icon": Icons.science},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        automaticallyImplyLeading: false,
        elevation: 0,
        // leading: const BackButton(color: Colors.black),
        title: const Text(
          "Find Right Education Institute",
          style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔎 SearchBar
            TextField(
              decoration: InputDecoration(
                hintText: "Search colleges, courses, universities...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 20),

            // 📈 Trending Searches
            Text(
              "Trending Searches",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: trendingSearches
                  .map((item) => Chip(
                label: Text(item),
                backgroundColor: Colors.purple.shade50,
                labelStyle: const TextStyle(color: Colors.purple),
              ))
                  .toList(),
            ),
            // const SizedBox(height: 20),

            // 💡 Suggestions for you
            // Text(
            //   "Suggestions",
            //   style: Theme.of(context).textTheme.titleMedium?.copyWith(
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            // const SizedBox(height: 10),
            // Column(
            //   children: suggestions
            //       .map(
            //         (s) => Card(
            //       margin: const EdgeInsets.symmetric(vertical: 6),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(12),
            //       ),
            //       child: ListTile(
            //         leading: const Icon(Icons.school, color: Colors.purple),
            //         title: Text(s),
            //         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            //       ),
            //     ),
            //   )
            //       .toList(),
            // ),
            const SizedBox(height: 20),

            // 🎯 Goals Section
            Text(
              "Select Your Goal",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: suggestions
                  .map((item) => Chip(
                label: Text(item),
                backgroundColor: Colors.purple.shade50,
                labelStyle: const TextStyle(color: Colors.purple),
              ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
