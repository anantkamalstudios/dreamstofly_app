import 'package:flutter/material.dart';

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
    // {"name": "IIT Madras", "location": "Chennai", "rating": "4.9", "image": "assets/clg_3.webp"},

  ];

  final List<Map<String, String>> collegeRanking = [
    {"name": "IIT Roorkee", "location": "Roorkee", "rating": "4.8", "image": "assets/clg_1.webp"},
    {"name": "JNU", "location": "Delhi", "rating": "4.6", "image": "assets/clg_2.webp"},
    // {"name": "VIT Vellore", "location": "Vellore", "rating": "4.5", "image": "assets/clg_3.webp"},

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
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
          height: 180, // Card height
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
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
                height:300,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: topUniversities.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,       // 2 cards per row
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 3 / 2, // Adjust card height/width
                  ),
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
                height: MediaQuery.of(context).size.height * 0.35,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: collegeRanking.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,       // 2 cards per row
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 3 / 2, // Adjust card height/width
                  ),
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

            ],
          ),
        ),
      ),
    );
  }


  Widget _universityCard(String name, String location, String rating, String imagePath) {
    return Container(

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
            height: 100,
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
