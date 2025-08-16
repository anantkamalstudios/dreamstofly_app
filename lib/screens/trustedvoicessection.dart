import 'package:flutter/material.dart';

class TrustedVoicesSection extends StatelessWidget {
  final List<Map<String, String>> testimonials = [
    {
      "image": "https://via.placeholder.com/150",
      "name": "Sneha’s Smooth Admissions",
      "views": "7.2K views"
    },
    {
      "image": "https://via.placeholder.com/150",
      "name": "Career Change Success Story",
      "views": "10.4K views"
    },
    {
      "image": "https://via.placeholder.com/150",
      "name": "Online MBA Experience",
      "views": "8.5K views"
    },
    {
      "image": "https://via.placeholder.com/150",
      "name": "Sneha’s Smooth Admissions",
      "views": "7.2K views"
    },
    {
      "image": "https://via.placeholder.com/150",
      "name": "Career Change Success Story",
      "views": "10.4K views"
    },
    {
      "image": "https://via.placeholder.com/150",
      "name": "Online MBA Experience",
      "views": "8.5K views"
    },
    // Add as many as you'd like
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Trusted Voices",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Hear them out",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: testimonials.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final t = testimonials[index];
              return _VoiceCard(
                imageUrl: t["image"]!,
                title: t["name"]!,
                subtitle: t["views"]!,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _VoiceCard extends StatelessWidget {
  final String imageUrl, title, subtitle;
  const _VoiceCard({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.black38,
            ),
          ),
          const Center(
            child: Icon(Icons.play_circle_fill, size: 48, color: Colors.white),
          ),
          Positioned(
            bottom: 12,
            left: 8,
            right: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
