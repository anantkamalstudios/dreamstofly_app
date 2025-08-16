import 'package:dreams_to_fly/screens/trustedvoicessection.dart';
import 'package:flutter/material.dart';

import 'ExpertGuidanceSection.dart';

class SuggestUniversityScreen extends StatelessWidget {
  // --- Mock Data ---
  final List<Map<String, String>> categories = [
    {"title": "Online MBA", "subtitle": "80+ Specializations"},
    {"title": "BCA Online", "subtitle": "50+ Colleges"},
    {"title": "MCA Online", "subtitle": "30+ Colleges"},
    {"title": "BBA Online", "subtitle": "40+ Colleges"},
    {"title": "Data Science", "subtitle": "20+ Programs"},
    {"title": "AI & ML", "subtitle": "15+ Programs"},
  ];

  final List<Map<String, String>> universityList = [
    {"name": "Jain University Online", "courseCount": "69"},
    {"name": "Amity University Online", "courseCount": "55"},
    {"name": " Manipal Online", "courseCount": "42"},
    {"name": "Chandigarh University", "courseCount": "37"},
    {"name": "LPU Online", "courseCount": "28"},
    {"name": "Symbiosis Online", "courseCount": "21"},
  ];

   SuggestUniversityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text("Suggest University",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Horizontal Scroll Cards ---
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final c = categories[index];
                  return _CategoryCard(
                    title: c["title"]!,
                    subtitle: c["subtitle"]!,
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // --- Explore Header ---
            Text(
              "Explore Over 100+ Online Universities & Compare on 30+ Factors",
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // --- University Grid (3 across) ---
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.7,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: universityList.length,
              itemBuilder: (context, idx) {
                final uni = universityList[idx];
                return _UniversityGridCard(
                  title: uni["name"]!,
                  subtitle: "${uni["courseCount"]} Courses",
                );
              },
            ),
            const SizedBox(height: 16),

// --- View All Button ---
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    builder: (context) {
                      return DraggableScrollableSheet(
                        expand: false,
                        initialChildSize: 0.85,
                        minChildSize: 0.4,
                        maxChildSize: 0.95,
                        builder: (context, scrollController) {
                          return Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // drag handle
                                Center(
                                  child: Container(
                                    height: 5,
                                    width: 40,
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[400],
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                                Text(
                                  "All Universities",
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Grid of popup cards
                                Expanded(
                                  child: GridView.builder(
                                    controller: scrollController,
                                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2, // 2 cards per row
                                      crossAxisSpacing: 12,
                                      mainAxisSpacing: 12,
                                      childAspectRatio: 0.9,
                                    ),
                                    itemCount: universityList.length,
                                    itemBuilder: (context, index) {
                                      final uni = universityList[index];
                                      return Card(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        elevation: 4,
                                        child: Padding(
                                          padding: const EdgeInsets.all(12),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              const Icon(Icons.school,
                                                  size: 40, color: Colors.purple),
                                              const SizedBox(height: 8),
                                              Text(
                                                uni["name"]!,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                "${uni["courseCount"]} Courses",
                                                style: const TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 12,
                                                ),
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
                          );
                        },
                      );
                    },
                  );
                },
                child: const Text("View All",style: TextStyle(color: Colors.white),),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              "Platform That Supports You End-to-End",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "From comparing universities to applying successfully, everything at one place.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),

            // --- Horizontal steps ---
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _StepCard(
                    icon: Icons.compare,
                    title: "Compare",
                    subtitle: "Top Universities",
                  ),
                  _StepCard(
                    icon: Icons.support_agent,
                    title: "Get Guidance",
                    subtitle: "From Experts",
                  ),
                  _StepCard(
                    icon: Icons.app_registration,
                    title: "Apply Easily",
                    subtitle: "Hassle-Free",
                  ),
                  // inside your _StepCard onTap:
                  _StepCard(
                    icon: Icons.view_list,
                    title: "View All",
                    subtitle: "",
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                        builder: (context) {
                          return DraggableScrollableSheet(
                            expand: false,
                            initialChildSize: 0.85,
                            minChildSize: 0.4,
                            maxChildSize: 0.95,
                            builder: (context, scrollController) {
                              return Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // drag handle
                                    Center(
                                      child: Container(
                                        height: 5,
                                        width: 40,
                                        margin: const EdgeInsets.only(bottom: 12),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[400],
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "All Universities",
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    // Grid of popup cards
                                    Expanded(
                                      child: GridView.builder(
                                        controller: scrollController,
                                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2, // 2 cards per row
                                          crossAxisSpacing: 12,
                                          mainAxisSpacing: 12,
                                          childAspectRatio: 0.9,
                                        ),
                                        itemCount: universityList.length,
                                        itemBuilder: (context, index) {
                                          final uni = universityList[index];
                                          return Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            elevation: 4,
                                            child: Padding(
                                              padding: const EdgeInsets.all(12),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  const Icon(Icons.school,
                                                      size: 40, color: Colors.purple),
                                                  const SizedBox(height: 8),
                                                  Text(
                                                    uni["name"]!,
                                                    textAlign: TextAlign.center,
                                                    style: const TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    "${uni["courseCount"]} Courses",
                                                    style: const TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 12,
                                                    ),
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
                              );
                            },
                          );
                        },
                      );
                    },

                  ),



                ],
              ),
            ),
            const SizedBox(height: 15),
            TrustedVoicesSection(),

            ExpertGuidanceSection(),
            FindUsInNewsSection(),
          ],
        ),
      ),
    );
  }
}

class FindUsInNewsSection extends StatelessWidget {
  final List<Map<String, String>> newsList = [
    {
      "image":
      "https://images.pexels.com/photos/261949/pexels-photo-261949.jpeg", // sample news image
      "title": "CollegeVidya featured in Times of India for EdTech innovation",
      "link": "https://timesofindia.indiatimes.com/"
    },
    {
      "image":
      "https://images.pexels.com/photos/3183150/pexels-photo-3183150.jpeg",
      "title": "Hindustan Times recognizes CollegeVidya’s career guidance impact",
      "link": "https://www.hindustantimes.com/"
    },
    {
      "image":
      "https://images.pexels.com/photos/21014/pexels-photo.jpg",
      "title": "India Today highlights new student support features",
      "link": "https://www.indiatoday.in/"
    },
  ];

  FindUsInNewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            "Find Us In The News",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),

          // Subtitle
          Text(
            "Recognized & covered by leading media houses",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 20),

          // Horizontal Scrollable News Cards
          SizedBox(
            height: 230, // increased a little to avoid overflow
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: newsList.length,
              itemBuilder: (context, index) {
                final news = newsList[index];
                return Container(
                  width: 220,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // News Image
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: Image.network(
                          news["image"]!,
                          height: 110,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      // Wrap text in Flexible so it won't overflow
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Flexible(
                          child: Text(
                            news["title"]!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const Spacer(), // pushes button to bottom

                      // Read More Button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            foregroundColor: Colors.purple,
                          ),
                          onPressed: () {
                            // TODO: open link
                          },
                          child: const Text("Read More"),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          )

        ],
      ),
    );
  }
}




// --- Custom Widgets ---

class _CategoryCard extends StatelessWidget {
  final String title, subtitle;
  const _CategoryCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  )),
              const Spacer(),
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class _UniversityGridCard extends StatelessWidget {
  final String title, subtitle;
  const _UniversityGridCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.school, size: 32, color: Colors.pinkAccent),
            const SizedBox(height: 8),
            Text(title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
            const Spacer(),
            Text(subtitle,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}
class _StepCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _StepCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: Colors.purple),
            const SizedBox(height: 12),
            Text(title,
                style:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}