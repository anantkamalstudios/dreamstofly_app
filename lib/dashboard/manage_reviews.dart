import 'package:flutter/material.dart';

class ReviewsModuleScreen extends StatelessWidget {
  const ReviewsModuleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F9),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.purple,
          title: const Text(
            'Your Reviews',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          bottom: const TabBar(
            labelColor: Colors.white, // 👈 selected tab text color
            unselectedLabelColor: Colors.black, // 👈 unselected tab text color
            indicatorColor: Colors.white,
            isScrollable: false,
            tabs: [
              Tab(text: 'Your Reviews'),
              Tab(text: 'Manage'),
              Tab(text: 'Rewards & T&C'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _YourReviewsTab(),
            _ManageReviewsTab(),
            _RewardsTermsTab(),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Your Reviews Tab
// ─────────────────────────────────────────────────────────────────────────────
class _YourReviewsTab extends StatelessWidget {
  const _YourReviewsTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _HeaderCTA(),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      _StatPill(
                        icon: Icons.check_circle,
                        label: 'Approved',
                        value: '12',
                      ),
                      SizedBox(width: 8),
                      _StatPill(
                        icon: Icons.hourglass_top,
                        label: 'Pending',
                        value: '03',
                      ),
                      SizedBox(width: 8),
                      _StatPill(
                        icon: Icons.cancel,
                        label: 'Rejected',
                        value: '02',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _SectionHeader(title: 'Recent Activity'),
                ],
              ),
            ),
          ),
          SliverList.separated(
            itemCount: _dummyReviews.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = _dummyReviews[index];
              return _ReviewCard(item: item);
            },
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _HeaderCTA extends StatelessWidget {
  const _HeaderCTA();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF3FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.rate_review,
              size: 28,
              color: Color(0xFF3D5AFE),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Share your college experience and help others decide. Earn rewards for quality reviews!',
              style: TextStyle(fontSize: 14, height: 1.3),
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              shadowColor: Colors.black,
              elevation: 4.0,
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => WriteReviewScreen()),
              );
            },
            child: const Text('Write a Review'),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatPill({
    required this.icon,
    required this.label,
    required this.value,
  });
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEAEAF0)),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 6),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(width: 4),
              Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAll;
  const _SectionHeader({required this.title, this.onViewAll});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
        if (onViewAll != null)
          TextButton(onPressed: onViewAll, child: const Text('View all')),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final ReviewItem item;
  const _ReviewCard({required this.item});

  Color _statusColor(ReviewStatus s) {
    switch (s) {
      case ReviewStatus.approved:
        return const Color(0xFF16A34A);
      case ReviewStatus.pending:
        return const Color(0xFFF59E0B);
      case ReviewStatus.rejected:
        return const Color(0xFFDC2626);
    }
  }

  String _statusLabel(ReviewStatus s) {
    switch (s) {
      case ReviewStatus.approved:
        return 'Approved';
      case ReviewStatus.pending:
        return 'Pending';
      case ReviewStatus.rejected:
        return 'Rejected';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEAEAF0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    color: const Color(0xFFEEF2FF),
                    width: 54,
                    height: 54,
                    child: const Icon(Icons.school, size: 28),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.college,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${item.course} • Batch of ${item.batch}',
                        style: const TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor(item.status).withOpacity(.08),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _statusLabel(item.status),
                    style: TextStyle(
                      color: _statusColor(item.status),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.star, size: 16),
                const SizedBox(width: 4),
                Text('${item.rating.toStringAsFixed(1)} / 5'),
                const SizedBox(width: 6),
                const Text('•', style: TextStyle(color: Color(0xFF9CA3AF))),
                const SizedBox(width: 6),
                Text(
                  item.createdAtLabel,
                  style: const TextStyle(color: Color(0xFF6B7280)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(item.snippet, maxLines: 3, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 10),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, size: 18),
                  label: const Text('Edit'),
                ),
                const SizedBox(width: 4),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, size: 18),
                  label: const Text('Share'),
                ),
                const Spacer(),
                if (item.status == ReviewStatus.approved)
                  Row(
                    children: const [
                      Icon(Icons.card_giftcard, size: 18),
                      SizedBox(width: 4),
                      Text('Rewarded'),
                    ],
                  )
                else if (item.status == ReviewStatus.pending)
                  Row(
                    children: const [
                      Icon(Icons.lock_clock, size: 18),
                      SizedBox(width: 4),
                      Text('Under review'),
                    ],
                  )
                else
                  Row(
                    children: const [
                      Icon(Icons.info_outline, size: 18),
                      SizedBox(width: 4),
                      Text('See reason'),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Manage Reviews Tab
// ─────────────────────────────────────────────────────────────────────────────
class _ManageReviewsTab extends StatefulWidget {
  const _ManageReviewsTab();
  @override
  State<_ManageReviewsTab> createState() => _ManageReviewsTabState();
}

class _ManageReviewsTabState extends State<_ManageReviewsTab> {
  String _selectedFilter = 'All';
  final filters = const ['All', 'Approved', 'Pending', 'Rejected'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search your reviews',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide.none,
                      ),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  onPressed: () {},
                  icon: const Icon(Icons.tune),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, i) {
                final f = filters[i];
                final selected = f == _selectedFilter;
                return ChoiceChip(
                  label: Text(f),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedFilter = f),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: filters.length,
            ),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = _dummyReviews[index];
                if (_selectedFilter != 'All' &&
                    _selectedFilter.toLowerCase() != item.status.name) {
                  return const SizedBox.shrink();
                }
                return _ManageTile(item: item);
              },
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemCount: _dummyReviews.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _ManageTile extends StatelessWidget {
  final ReviewItem item;
  const _ManageTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEAEAF0)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.college,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${item.course} • ${item.batch}',
                      style: const TextStyle(color: Color(0xFF6B7280)),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (v) {},
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                  PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star, size: 16),
              const SizedBox(width: 4),
              Text('${item.rating.toStringAsFixed(1)}'),
              const Spacer(),
              _StatusDot(
                label: item.status.name.capitalize(),
                color: _statusToColor(item.status),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 6,
              runSpacing: -6,
              children: [
                _Tag('Hostel'),
                _Tag('Placements'),
                _Tag('Campus Life'),
                _Tag('Faculty'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.visibility),
                label: const Text('Preview'),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit),
                label: const Text('Edit'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  final String label;
  final Color color;
  const _StatusDot({required this.label, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  const _Tag(this.label);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Color(0xFF374151)),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Rewards, Approval, Terms & Conditions Tab
// ─────────────────────────────────────────────────────────────────────────────
class _RewardsTermsTab extends StatelessWidget {
  const _RewardsTermsTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _RewardsCard(),
          SizedBox(height: 12),
          _ApprovalTimeline(),
          SizedBox(height: 12),
          _TermsAccordion(),
          SizedBox(height: 28),
        ],
      ),
    );
  }
}

class _RewardsCard extends StatelessWidget {
  const _RewardsCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAEAF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.card_giftcard),
              SizedBox(width: 8),
              Text(
                'Rewards Summary',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              _RewardStat(value: '₹150', label: 'Earned'),
              SizedBox(width: 8),
              _RewardStat(value: '₹50', label: 'Pending'),
              SizedBox(width: 8),
              _RewardStat(value: '₹100', label: 'Redeemed'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.wallet),
                label: const Text('Redeem'),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.history),
                label: const Text('History'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RewardStat extends StatelessWidget {
  final String value;
  final String label;
  const _RewardStat({required this.value, required this.label});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEAEAF0)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
          ],
        ),
      ),
    );
  }
}

class _ApprovalTimeline extends StatelessWidget {
  const _ApprovalTimeline();
  @override
  Widget build(BuildContext context) {
    final steps = [
      ('Submitted', 'We received your review.'),
      ('Quality Check', 'Our team validates authenticity & depth.'),
      ('Approved', 'Eligible for rewards and publication.'),
      ('Published', 'Visible on college page.'),
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAEAF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.timeline),
              SizedBox(width: 8),
              Text(
                'Approval Flow',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < steps.length; i++)
            _TimelineTile(
              title: steps[i].$1,
              subtitle: steps[i].$2,
              isLast: i == steps.length - 1,
            ),
        ],
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isLast;
  const _TimelineTile({
    required this.title,
    required this.subtitle,
    this.isLast = false,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            if (!isLast)
              Container(width: 2, height: 36, color: const Color(0xFFE5E7EB)),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TermsAccordion extends StatelessWidget {
  const _TermsAccordion();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _AccordionItem(
          title: 'Review Rewards — Eligibility',
          points: [
            'Only authentic, first‑hand experiences are eligible.',
            'Minimum 150 words with helpful specifics.',
            'Duplicate or AI‑generated content may be rejected.',
            'One review per college per course per semester.',
          ],
        ),
        SizedBox(height: 8),
        _AccordionItem(
          title: 'Approval Criteria',
          points: [
            'Clarity, depth, and evidence (e.g., fee receipts, ID) speed approvals.',
            'No abusive language or personal attacks.',
            'Avoid promotional or defamatory content.',
          ],
        ),
        SizedBox(height: 8),
        _AccordionItem(
          title: 'Payouts & Redemption',
          points: [
            'Rewards are credited within 7–10 working days post‑approval.',
            'Redeem via wallet or gift vouchers when threshold is met.',
            'Regional or tax rules may apply to redemptions.',
          ],
        ),
      ],
    );
  }
}

class _AccordionItem extends StatelessWidget {
  final String title;
  final List<String> points;
  const _AccordionItem({required this.title, required this.points});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAEAF0)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          children: [
            for (final p in points)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('•  '),
                    Expanded(child: Text(p)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Dummy Models & Data (replace with your API)
// ─────────────────────────────────────────────────────────────────────────────
enum ReviewStatus { approved, pending, rejected }

Color _statusToColor(ReviewStatus s) {
  switch (s) {
    case ReviewStatus.approved:
      return const Color(0xFF16A34A);
    case ReviewStatus.pending:
      return const Color(0xFFF59E0B);
    case ReviewStatus.rejected:
      return const Color(0xFFDC2626);
  }
}

class ReviewItem {
  final String college;
  final String course;
  final String batch;
  final double rating;
  final String snippet;
  final ReviewStatus status;
  final DateTime createdAt;
  ReviewItem({
    required this.college,
    required this.course,
    required this.batch,
    required this.rating,
    required this.snippet,
    required this.status,
    required this.createdAt,
  });
  String get createdAtLabel {
    final now = DateTime.now();
    final diff = now.difference(createdAt);
    if (diff.inDays >= 1) return '${diff.inDays}d ago';
    if (diff.inHours >= 1) return '${diff.inHours}h ago';
    return '${diff.inMinutes}m ago';
  }
}

extension _Cap on String {
  String capitalize() => isEmpty ? this : this[0].toUpperCase() + substring(1);
}

final _dummyReviews = <ReviewItem>[
  ReviewItem(
    college: 'ABC Institute of Technology',
    course: 'B.Tech CSE',
    batch: '2024',
    rating: 4.5,
    snippet:
        'Great faculty and excellent placement support. Campus life is vibrant with many clubs. Labs are well‑equipped.',
    status: ReviewStatus.approved,
    createdAt: DateTime.now().subtract(const Duration(hours: 5)),
  ),
  ReviewItem(
    college: 'XYZ College of Management',
    course: 'MBA Finance',
    batch: '2023',
    rating: 4.2,
    snippet:
        'Strong industry exposure and case‑study based learning. Hostel could be better, but overall value for money.',
    status: ReviewStatus.pending,
    createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
  ),
  ReviewItem(
    college: 'National Medical University',
    course: 'MBBS',
    batch: '2025',
    rating: 3.8,
    snippet:
        'Intense academics with supportive seniors. Clinical rotations are solid. Mess food is average.',
    status: ReviewStatus.rejected,
    createdAt: DateTime.now().subtract(const Duration(days: 3, hours: 4)),
  ),
  ReviewItem(
    college: 'Global School of Law',
    course: 'LLB',
    batch: '2026',
    rating: 4.0,
    snippet:
        'Library resources are top‑notch and moot courts are regular. Internship cell is responsive.',
    status: ReviewStatus.approved,
    createdAt: DateTime.now().subtract(const Duration(days: 2, hours: 6)),
  ),
];

class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({super.key});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _college;
  double _overallRating = 0;
  final _titleController = TextEditingController();
  final _reviewController = TextEditingController();
  final _prosController = TextEditingController();
  final _consController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text(
          "Write a Review",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // College selection dropdown
              const Text(
                "Select College",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Choose your college",
                ),
                items: ["IIT Delhi", "IIM Ahmedabad", "AIIMS Delhi"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _college = val),
                validator: (val) =>
                    val == null ? "Please select a college" : null,
              ),
              const SizedBox(height: 16),

              // Rating
              const Text(
                "Overall Rating",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: () =>
                        setState(() => _overallRating = index + 1.0),
                    icon: Icon(
                      index < _overallRating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),

              // Title
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Review Title",
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter a title" : null,
              ),
              const SizedBox(height: 16),

              // Review body
              TextFormField(
                controller: _reviewController,
                decoration: const InputDecoration(
                  labelText: "Your Review",
                  border: OutlineInputBorder(),
                ),
                minLines: 4,
                maxLines: 6,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter review details" : null,
              ),
              const SizedBox(height: 16),

              // Pros
              TextFormField(
                controller: _prosController,
                decoration: const InputDecoration(
                  labelText: "Pros",
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),

              // Cons
              TextFormField(
                controller: _consController,
                decoration: const InputDecoration(
                  labelText: "Cons",
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 24),

              // Submit button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.purple,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Review submitted for approval!"),
                        ),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    "Submit Review",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
