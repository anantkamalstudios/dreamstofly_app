import 'package:dreams_to_fly/dashboard/ProfessionalExperiencePage.dart';
import 'package:dreams_to_fly/dashboard/your_profile.dart';
import 'package:dreams_to_fly/screens/home.dart';
import 'package:flutter/material.dart';

import '../screens/get_started.dart';
import 'applied_colleges.dart';
import 'desire_college.dart';
import 'educational_info.dart';
import 'manage_reviews.dart';
class DashboardScreen extends StatelessWidget {
  final List<Map<String, dynamic>> topMenu = [
    {"icon": Icons.person, "label": "Your Profile", "builder": (context) => DashboardScreen()},
    {"icon": Icons.school, "label": "Applied Colleges", "builder": (context) => AppliedCollegesPage()},
    {"icon": Icons.reviews, "label": "Your Reviews", "builder": (context) => ReviewsModuleScreen()},
    {"icon": Icons.pending_actions, "label": "Pending Application", "builder": (context) => DashboardScreen()},
    {"icon": Icons.settings, "label": "Account Setting", "builder": (context) => DashboardScreen()},
    {"icon": Icons.logout, "label": "Logout", "builder": (context) => DashboardScreen()},
  ];

  final List<Map<String, String>> steps = [
    {"title": "Your Details", "subtitle": "Fill your basic details"},
    {"title": "Education Info", "subtitle": "Add your education history"},
    {"title": "Desire Colleges", "subtitle": "Enter Desire Colleges"},
    {"title": "Professional Experience", "subtitle": "Add your Professional Experience"},
    {"title": "Review & Submit", "subtitle": "Check before submitting"},
  ];

   DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.purple,
        title: const Text("Your Dashboard",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Horizontal menu
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: topMenu.map((menu) {
                    return GestureDetector(
                      onTap: (){
                        if (menu["label"] == "Logout") {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) =>  HomeScreen()),
                          );
                        }
                        else if (menu["builder"] != null && menu["label"] != "Your Profile") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (ctx) => menu["builder"](ctx)),
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Column(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.purple.shade50,
                              child: Icon(menu["icon"], color: Colors.purple),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              menu["label"],
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: List.generate(steps.length, (index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [Colors.purple.shade200, Colors.purple.shade300],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        "${index + 1}. ${steps[index]['title']}",
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        steps[index]['subtitle']!,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.purple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          if (index == 0) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => YourDetailsPage()),
                            );
                          }
                          if (index == 1) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const EducationDetailsPage()),
                            );
                          }
                          if (index == 2) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const DesireCollegesPage()),
                            );
                          }
                          if (index == 3) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const ProfessionalExperiencePage()),
                            );
                          }
                          else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Navigating to step ${index + 1}...")),
                            );
                          }
                        },
                        child: const Text("Save & Next"),
                      ),
                    ),
                  );
                }),
              ),
            ),

          ],
        ),
      ),
    );
  }
}