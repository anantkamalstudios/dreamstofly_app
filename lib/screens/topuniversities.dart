import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class TopUniversitiesPage extends StatefulWidget {
  const TopUniversitiesPage({super.key});

  @override
  State<TopUniversitiesPage> createState() => _TopUniversitiesPageState();
}

class _TopUniversitiesPageState extends State<TopUniversitiesPage> {
  bool _showCourses = false; // toggle flag

  final List<String> courses = [
    "MBA",
    "BBA",
    "B.Tech",
    "M.Tech",
    "BA",
    "MA",
    "B.Sc",
    "M.Sc",
    "LLB",
    "LLM",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Custom AppBar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Top Universities",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),

                  /// Show All Courses Toggle
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showCourses = true;
                      });
                    },
                    child: Row(
                      children: [
                        Text(
                          _showCourses ? "Hide Courses" : "Show All Courses",
                          style: TextStyle(
                            color: Colors.purple.shade700,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _showCourses
                              ? Icons.keyboard_arrow_up
                              : Icons.arrow_forward_ios,
                          size: 14,
                          color: Colors.purple,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// Show Courses List inside same page
            if (_showCourses)
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      child: ListTile(
                        title: Text(
                          courses[index],
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        trailing:
                        const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => OnlineMBAUniversitiesPage()),
                          );

                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}



class CoursesListPage extends StatelessWidget {
  final List<String> courses = [
    "MBA",
    "BBA",
    "B.Tech",
    "M.Tech",
    "BA",
    "MA",
    "B.Sc",
    "M.Sc",
    "LLB",
    "LLM",
  ];

  CoursesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Courses"),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 2,
            child: ListTile(
              title: Text(
                courses[index],
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => OnlineMBAUniversitiesPage()),
                );

              },
            ),
          );
        },
      ),
    );
  }
}



class OnlineMBAUniversitiesPage extends StatelessWidget {
  final List<String> specialisations = [
    "General Management",
    "Finance",
    "Data Science",
    "Operations",
    "Digital Marketing",
    // ...more
  ];

  final List<Map<String, String>> universities = [
    {
      "name": "Jain University Online",
      "rating": "4.6",
      "reviews": "242",
      "fee": "₹49,000/Sem",
      "accreditation": "UGC, NAAC A++"
    },
    {
      "name": "NMIMS Online",
      "rating": "4.7",
      "reviews": "173",
      "fee": "₹55,000/Sem",
      "accreditation": "UGC-DEB, NAAC A+"
    },
    // Add more...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Top Online MBA Colleges",
            style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
        backgroundColor: Colors.purple,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle:
        const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Specialized Filters (chips)
            SizedBox(
              height: 50,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: specialisations.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  return Chip(
                    label: Text(specialisations[i]),
                    backgroundColor: Colors.grey.shade200,
                  );
                },
              ),
            ),
            const Divider(),

            // University listing
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: universities.length,
                itemBuilder: (context, idx) {
                  final u = universities[idx];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(u["name"]!,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.star, size: 16, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text("${u["rating"]!} (${u["reviews"]!})"),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(u["fee"]!,
                              style: TextStyle(color: Colors.purple.shade800)),
                          const SizedBox(height: 6),
                          Text(u["accreditation"]!, style: const TextStyle(fontSize: 12)),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  // Brochure flow
                                },
                                child: const Text("Coming Brochure"),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: () {
                                  // Add to compare flow
                                },
                                child: const Text("Add to Compare"),
                              ),
                              const Spacer(),
                              TextButton(
                                onPressed: () {
                                  // Listen podcast or other CTA
                                },
                                child: const Text("Listen Podcast →"),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}






