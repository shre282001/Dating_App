import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class DateNowScreen extends StatefulWidget {
  const DateNowScreen({super.key});

  @override
  State<DateNowScreen> createState() => _DateNowScreenState();
}

class _DateNowScreenState extends State<DateNowScreen> {
  String _selectedTab = 'Today';
  final List<String> _tabs = ['Today', 'Tomorrow', 'Weekend'];

  final List<_DatePlan> _plans = [
    _DatePlan(
      venue: 'Olive Bar, Mahalaxmi',
      distance: '3.4 km away',
      dayLabel: 'TODAY',
      time: '8:30 PM',
      type: 'Dinner',
      title: 'Pasta & Honest Chats',
      description: 'Foodie looking for a dinner buddy 🍝',
      matchPercent: 88,
      seats: 'Just 1',
      paying: "I'll pay",
      hostName: 'Ananya, 25 ✓',
      hostSub: 'she/her · Foodie',
      isLive: true,
      bgColor: Color(0xFF1A1A2E),
    ),
    _DatePlan(
      venue: 'Blue Tokai, Koregaon Park',
      distance: '1.2 km away',
      dayLabel: 'TODAY',
      time: '5:00 PM',
      type: 'Coffee',
      title: 'Coffee & Good Conversations',
      description: 'Looking for a chill coffee date ☕',
      matchPercent: 92,
      seats: 'Just 1',
      paying: "We split",
      hostName: 'Kabir, 27 ✓',
      hostSub: 'he/him · Engineer',
      isLive: false,
      bgColor: Color(0xFF2D1B69),
    ),
    _DatePlan(
      venue: 'Haiku, Bandra',
      distance: '5.6 km away',
      dayLabel: 'TODAY',
      time: '7:30 PM',
      type: 'Drinks',
      title: 'Sushi & Sake Night',
      description: 'Japanese food lover 🍱',
      matchPercent: 78,
      seats: 'Just 1',
      paying: "They pay",
      hostName: 'Priya, 24 ✓',
      hostSub: 'she/her · Designer',
      isLive: true,
      bgColor: Color(0xFF1B3A4B),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Date ',
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.textDark),
                        ),
                        TextSpan(
                          text: 'Now',
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 14, color: AppColors.primary),
                        const SizedBox(width: 6),
                        Text('My Plans', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                        const SizedBox(width: 6),
                        Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                          child: const Center(child: Text('2', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Tab row
            Row(
              children: _tabs.map((tab) {
                final isSelected = tab == _selectedTab;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = tab),
                  child: Container(
                    margin: EdgeInsets.only(left: tab == _tabs.first ? 20 : 8),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primaryLight : Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: isSelected ? AppColors.primary : AppColors.divider,
                      ),
                    ),
                    child: Text(
                      tab,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected ? AppColors.primary : AppColors.textDark,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // Date cards
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _plans.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (_, i) => _DateCard(plan: _plans[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DatePlan {
  final String venue;
  final String distance;
  final String dayLabel;
  final String time;
  final String type;
  final String title;
  final String description;
  final int matchPercent;
  final String seats;
  final String paying;
  final String hostName;
  final String hostSub;
  final bool isLive;
  final Color bgColor;

  _DatePlan({
    required this.venue, required this.distance, required this.dayLabel,
    required this.time, required this.type, required this.title,
    required this.description, required this.matchPercent, required this.seats,
    required this.paying, required this.hostName, required this.hostSub,
    required this.isLive, required this.bgColor,
  });
}

class _DateCard extends StatelessWidget {
  final _DatePlan plan;

  const _DateCard({required this.plan});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        color: plan.bgColor,
        child: Stack(
          children: [
            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Live badge + distance
                  Row(
                    children: [
                      if (plan.isLive)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.trustGreen,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                              const SizedBox(width: 4),
                              Text('Live · ${plan.venue}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.navigation, size: 12, color: Colors.white60),
                      const SizedBox(width: 4),
                      Text(plan.distance, style: const TextStyle(color: Colors.white60, fontSize: 12)),
                    ],
                  ),

                  const SizedBox(height: 140),

                  // Day/Time/Type chips
                  Row(
                    children: [
                      _Chip(label: plan.dayLabel, icon: Icons.calendar_today, color: AppColors.primary),
                      const SizedBox(width: 8),
                      _Chip(label: plan.time, icon: Icons.access_time, color: Colors.white24),
                      const SizedBox(width: 8),
                      _Chip(label: plan.type, icon: Icons.restaurant, color: Colors.white24),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Title
                  Text(plan.title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(plan.description, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 10),

                  // Match + attributes
                  Row(
                    children: [
                      _AttrChip(emoji: '💜', label: '${plan.matchPercent}% match'),
                      const SizedBox(width: 8),
                      _AttrChip(emoji: '👤', label: plan.seats),
                      const SizedBox(width: 8),
                      _AttrChip(emoji: '😊', label: plan.paying),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Divider
                  const Divider(color: Colors.white12, height: 1),
                  const SizedBox(height: 12),

                  // Host row
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white30,
                        ),
                        child: Center(
                          child: Text(plan.hostName[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(plan.hostName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                          Text(plan.hostSub, style: const TextStyle(color: Colors.white60, fontSize: 12)),
                        ],
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Profile →', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _Chip({required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _AttrChip extends StatelessWidget {
  final String emoji;
  final String label;

  const _AttrChip({required this.emoji, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
