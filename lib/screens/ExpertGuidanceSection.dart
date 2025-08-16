import 'package:flutter/material.dart';

class ExpertGuidanceSection extends StatelessWidget {
  final List<Map<String, String>> experts = [
    {
      "name": "Anjali",
      "msg": "Hi, I’m Anjali – your career expert. Ask me anything!",
      "image": "https://via.placeholder.com/150"
    },
    {
      "name": "Rohit",
      "msg": "Hello, I can guide you with course selections and admissions.",
      "image": "https://via.placeholder.com/150"
    },
    {
      "name": "Sneha",
      "msg": "Confused about universities? Let me help you choose.",
      "image": "https://via.placeholder.com/150"
    },
  ];

  ExpertGuidanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Say goodbye to faceless call centers",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Right guidance from experts",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 10),

          // Horizontal experts scroll
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: experts.length,
              itemBuilder: (context, index) {
                final expert = experts[index];
                return Container(
                  width: 250,
                  margin: const EdgeInsets.only(right: 16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(expert["image"]!),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            expert["msg"]!,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // CTA button
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Colors.purple,
              ),
              icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
              label: const Text(
                "Chat with Expert",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                // TODO: Open chat or expert connect screen
              },
            ),
          ),
        ],
      ),
    );
  }
}
