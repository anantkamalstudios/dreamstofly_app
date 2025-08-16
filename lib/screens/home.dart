import 'package:dreams_to_fly/screens/profilepage.dart';
import 'package:dreams_to_fly/screens/searchscreen.dart';
import 'package:dreams_to_fly/screens/topuniversities.dart';
import 'package:dreams_to_fly/screens/topuniversities.dart';
import 'package:flutter/material.dart';
import 'UniversityScreen.dart';
import '../dashboard/dashboard.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> studyGoals = [
    {"title": "Engineering", "image": "assets/engineering.webp"},
    {"title": "Management", "image": "assets/management.webp"},
    {"title": "Medical", "image": "assets/medical.webp"},
    {"title": "Law", "image": "assets/law.webp"},
    {"title": "Arts", "image": "assets/arts.webp"},
  ];

  final List<Map<String, String>> programs = [
    {"title": "B.Tech", "image": "assets/btech.webp"},
    {"title": "MBA", "image": "assets/mba.webp"},
    {"title": "MBBS", "image": "assets/mbbs.webp"},
    {"title": "LLB", "image": "assets/llb.webp"},
  ];

  final List<Map<String, String>> topColleges = [
    {
      "name": "IIT Bombay",
      "location": "Mumbai",
      "rating": "4.8",
      "image": "assets/clg_1.webp"
    },
    {
      "name": "IIM Ahmedabad",
      "location": "Ahmedabad",
      "rating": "4.9",
      "image": "assets/clg_2.webp"
    },
    {
      "name": "AIIMS Delhi",
      "location": "Delhi",
      "rating": "4.7",
      "image": "assets/clg_3.webp"
    },
    {
      "name": "IIT Bombay",
      "location": "Mumbai",
      "rating": "4.8",
      "image": "assets/clg_1.webp"
    },
    {
      "name": "IIM Ahmedabad",
      "location": "Ahmedabad",
      "rating": "4.9",
      "image": "assets/clg_2.webp"
    },
    {
      "name": "AIIMS Delhi",
      "location": "Delhi",
      "rating": "4.7",
      "image": "assets/clg_3.webp"
    },
    {
      "name": "IIT Bombay",
      "location": "Mumbai",
      "rating": "4.8",
      "image": "assets/clg_1.webp"
    },
    {
      "name": "IIM Ahmedabad",
      "location": "Ahmedabad",
      "rating": "4.9",
      "image": "assets/clg_2.webp"
    },
    {
      "name": "AIIMS Delhi",
      "location": "Delhi",
      "rating": "4.7",
      "image": "assets/clg_3.webp"
    },
  ];
  final List<Map<String, String>> topUniversities = [
    {"name": "IIT Delhi", "location": "Delhi", "rating": "4.8", "image": "assets/clg_1.webp"},
    {"name": "IIT Kanpur", "location": "Kanpur", "rating": "4.7", "image": "assets/clg_2.webp"},
     {"name": "IIT Madras", "location": "Chennai", "rating": "4.9", "image": "assets/clg_3.webp"},
    {"name": "IIT Delhi", "location": "Delhi", "rating": "4.8", "image": "assets/clg_1.webp"},
    {"name": "IIT Kanpur", "location": "Kanpur", "rating": "4.7", "image": "assets/clg_2.webp"},
    {"name": "IIT Madras", "location": "Chennai", "rating": "4.9", "image": "assets/clg_3.webp"},


  ];

  final List<Map<String, String>> collegeRanking = [
    {"name": "IIT Roorkee", "location": "Roorkee", "rating": "4.8", "image": "assets/clg_1.webp"},
    {"name": "JNU", "location": "Delhi", "rating": "4.6", "image": "assets/clg_2.webp"},
     {"name": "VIT Vellore", "location": "Vellore", "rating": "4.5", "image": "assets/clg_3.webp"},

  ];

  final List<Map<String, String>> newsList = [
    {
      "image": "assets/neet.webp",
      "title": "NEET 2025 Registration Starts from Today – Apply Now",
      "date": "Aug 14, 2025"
    },
    {
      "image": "assets/techfest.webp",
      "title": "IIT Bombay to Host International Tech Fest",
      "date": "Aug 10, 2025"
    },
    {
      "image": "assets/mba10.webp",
      "title": "Top 10 MBA Colleges in India – Updated 2025 List",
      "date": "Aug 08, 2025"
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("DreamsToFly",style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold ),),
      ),
      drawer: CustomDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: "Search for colleges, exams, courses...",
                    prefixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Select Your Study Goal
                _sectionTitle("Select Your Study Goal"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 100,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: studyGoals.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final goal = studyGoals[index];
                      return _studyGoalCard(goal["title"]!, goal["image"]!);
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Explore Programs
                _sectionTitle("Explore Programs"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 160,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: programs.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final program = programs[index];
                      return _programCard(program["title"]!, program["image"]!);
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Top 10 Colleges
                _sectionTitle("Top 10 Colleges"),
                const SizedBox(height: 10),
                  SizedBox(
                      height: 300, // Card height
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: topColleges.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final college = topColleges[index];
                return _collegeCard(
                  college["name"]!,
                  college["location"]!,
                  college["rating"]!,
                  college["image"]!,
                );
              },
            ),
                  ),
                const SizedBox(height: 10),
                _sectionTitle("Top Universities/Colleges"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 200,
                  child: ListView.separated(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: topUniversities.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final uni = topUniversities[index];
                      return _universityCard(
                        uni["name"]!,
                        uni["location"]!,
                        uni["rating"]!,
                        uni["image"]!,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                _sectionTitle("College Ranking 2025"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 300,
                  child: ListView.separated(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: collegeRanking.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final college = collegeRanking[index];
                      return _collegeCard(
                        college["name"]!,
                        college["location"]!,
                        college["rating"]!,
                        college["image"]!,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                _sectionTitle("Latest News & Stories"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: newsList.length,
                    itemBuilder: (context, index) {
                      final item = newsList[index];
                      return _newsCard(item['image']!, item['title']!, item['date']!);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _universityCard(String name, String location, String rating, String imagePath) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6, spreadRadius: 2),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: 120, // smaller height
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 14),
                    const SizedBox(width: 4),
                    Text(rating, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _newsCard(String imageUrl, String title, String date) {
    return Container(
      width: 200, // adjust as needed
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6, spreadRadius: 2),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imageUrl,
              height: 120, width: double.infinity, fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(date,
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }



  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _studyGoalCard(String title, String imagePath) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
        ),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _programCard(String title, String imagePath) {
    return Container(
      width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
        ),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: const BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
          ),
          child: Text(
            title,
            style: const TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

}


Widget _collegeCard(String name, String location, String rating, String imagePath) {
  return Container(
    width: 140, // Card width
    height: 200,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      boxShadow: [
        BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6, spreadRadius: 2),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          child: Image.asset(
            imagePath,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text(location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.orange, size: 14),
                  const SizedBox(width: 4),
                  Text(rating, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

//
//
class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header
          InkWell(
            onTap: () {
              Navigator.pop(context); // Close drawer first
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DashboardScreen()),
              );
            },
            child: UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Colors.purple,
              ),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/profile.jpg'), // Your profile pic
              ),
              accountName: Text(
                'Harshhada', // Username
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              accountEmail: Text(
                'harshhada@example.com', // Optional
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),

          // Selected Goals Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: Text(
              "Selected Goals",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
          //   child: Wrap(
          //     spacing: 8,
          //     runSpacing: 8,
          //     children: [
          //       _goalChip("Engineering"),
          //       _goalChip("Medical"),
          //       _goalChip("Management"),
          //     ],
          //   ),
          // ),
          const Divider(),

          // Menu Items
          _drawerItem(Icons.home, "Home", () {}),
          _drawerItem(Icons.star, "Top Colleges", () {}),
          _drawerItem(Icons.book, "Courses", () {}),
          _drawerItem(Icons.notifications, "Notifications", () {}),
          _drawerItem(Icons.settings, "Settings", () {}),
        ],
      ),
    );
  }

  // Drawer Item Widget
  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: TextStyle(fontSize: 15)),
      onTap: onTap,
    );
  }

  // Goal Chip Widget (Collegedunia style)
  Widget _goalChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.shade300),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.orange.shade700,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}



class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  int _selectedIndex = 0;

  // Screens for bottom nav
  final List<Widget> _pages = [
     HomeScreen(),
    SuggestUniversityScreen(),
    SearchPage(),
    TopUniversitiesPage(),
    ProfileScreen(),

  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.purple.shade500,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "University"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "University"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// class HomeContent extends StatelessWidget {
//   const HomeContent({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.purple,
//         title: const Text(
//           "DreamsToFly",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//       ),
//       drawer: CustomDrawer(),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // 🔹 Keep all your existing HomeScreen content here
//                 // Example: Search bar, study goals, programs, top colleges, etc.
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

