import 'package:dreams_to_fly/screens/scholarshipsscreen.dart';
import 'package:dreams_to_fly/screens/studyabroadscreen.dart';
import 'package:flutter/material.dart';

import 'counsellingscreen.dart';
import 'examscreen.dart';

class WhatAreYouLookingForScreen extends StatefulWidget {
  const WhatAreYouLookingForScreen({super.key});

  @override
  State<WhatAreYouLookingForScreen> createState() => _WhatAreYouLookingForScreenState();
}

class _WhatAreYouLookingForScreenState extends State<WhatAreYouLookingForScreen> {
  final List<Map<String, String>> options = [
    {"title": "Colleges", "image": "assets/colleges.webp"},
    {"title": "Courses", "image": "assets/courses.webp"},
    {"title": "Exams", "image": "assets/exam.webp"},
    {"title": "Scholarships", "image": "assets/scholarships.webp"},
    {"title": "Counselling", "image": "assets/counselling.webp"},
    {"title": "Study Abroad", "image": "assets/study_abroad.webp"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "What are you looking for right now?",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Select one option",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Expanded(
                    child: GridView.builder(
                      itemCount: options.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 3 / 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final option = options[index];
                        return GestureDetector(
                          onTap: () {
                            if (option["title"] == "Colleges") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const CoursesScreen()),
                              );
                            } else if (option["title"] == "Courses") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const CitySelectionScreen()),
                              );
                            } else if (option["title"] == "Exams") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const ExamsScreen()),
                              );
                            } else if (option["title"] == "Scholarships") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const ScholarshipsScreen()),
                              );
                            } else if (option["title"] == "Counselling") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const CounsellingScreen()),
                              );
                            } else if (option["title"] == "Study Abroad") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const StudyAbroadScreen()),
                              );
                            }
                          },

                          child: _buildOptionCard(option["title"]!, option["image"]!),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/bg.webp"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildOptionCard(String title, String image) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
        ),
      ),
      child: Center(
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),
    );
  }
}

// ===================== Courses Screen =====================
class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  final List<String> courses = const ["B.Tech", "MBA", "MBBS", "B.Sc", "BA", "B.Com"];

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
                _buildAppBar(context, "Which course are you looking for?"),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: courses.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _buildListTile(
                        context,
                        courses[index],
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) =>  CitySelectionScreen()),
                          );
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

// ===================== City Selection Screen =====================
class CitySelectionScreen extends StatelessWidget {
  const CitySelectionScreen({super.key});

  final List<String> cities = const [
    "Mumbai",
    "Delhi",
    "Bengaluru",
    "Chennai",
    "Kolkata",
    "Hyderabad"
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
                _buildAppBar(context, "Which city are you looking for?"),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: cities.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _buildListTile(
                        context,
                        cities[index],
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CollegesListScreen(
                                selectedCity: cities[index],
                              ),
                            ),
                          );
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


// ===================== Shared UI Helpers =====================
Widget _buildBackground() {
  return Container(
    decoration: const BoxDecoration(
      image: DecorationImage(
        image: AssetImage("assets/bg.webp"), // Same background for all screens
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

Widget _buildListTile(BuildContext context, String title, VoidCallback onTap) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: Colors.white.withOpacity(0.85),
    ),
    child: ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ),
  );
}


// ===================== Colleges List Screen =====================
class CollegesListScreen extends StatelessWidget {
  final String selectedCity;
  const CollegesListScreen({super.key, required this.selectedCity});

  final List<Map<String, String>> colleges = const [
    {
      "name": "Indian Institute of Technology Bombay",
      "location": "Mumbai",
      "rating": "4.8",
      "image": "assets/clg_1.webp"
    },
    {
      "name": "Delhi University",
      "location": "Delhi",
      "rating": "4.5",
      "image": "assets/clg_2.webp"
    },
    {
      "name": "Christ University",
      "location": "Bengaluru",
      "rating": "4.6",
      "image": "assets/clg_3.webp"
    },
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
                _buildAppBar(context, "Colleges in $selectedCity"),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search colleges",
                      fillColor: Colors.white.withOpacity(0.85),
                      filled: true,
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: colleges.length,
                    itemBuilder: (context, index) {
                      final college = colleges[index];
                      return _buildCollegeCard(
                        college["name"]!,
                        college["location"]!,
                        college["rating"]!,
                        college["image"]!,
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

  Widget _buildCollegeCard(String name, String location, String rating, String image) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
            child: Image.asset(
              image,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(location, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(rating, style: const TextStyle(fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
