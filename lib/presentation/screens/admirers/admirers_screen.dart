import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class AdmirersScreen extends StatefulWidget {
  const AdmirersScreen({super.key});

  @override
  State<AdmirersScreen> createState() => _AdmirersScreenState();
}

class _AdmirersScreenState extends State<AdmirersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  const Text('Admirers', style: AppTextStyles.h1),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Text('🌹', style: TextStyle(fontSize: 14)),
                        const SizedBox(width: 4),
                        Text('Send a Rose', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TabBar(
              controller: _tabController,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textMedium,
              indicatorColor: AppColors.primary,
              indicatorWeight: 2,
              tabs: const [
                Tab(text: 'Liked You'),
                Tab(text: 'Your Likes'),
                Tab(text: 'Matches'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _AdmirerGrid(count: 6),
                  _AdmirerGrid(count: 4, blurred: true),
                  _AdmirerGrid(count: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdmirerGrid extends StatelessWidget {
  final int count;
  final bool blurred;

  const _AdmirerGrid({required this.count, this.blurred = false});

  static const List<Color> _colors = [
    Color(0xFF9B59B6), Color(0xFF3498DB), Color(0xFF2ECC71),
    Color(0xFFE74C3C), Color(0xFFF39C12), Color(0xFF1ABC9C),
    Color(0xFFE67E22), Color(0xFF8E44AD),
  ];

  static const List<String> _names = [
    'Priya', 'Arjun', 'Meera', 'Rohan', 'Sara', 'Dev', 'Anaya', 'Krish'
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: count,
      itemBuilder: (_, i) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: _colors[i % _colors.length]),
              Center(
                child: Text(
                  _names[i % _names.length][0],
                  style: const TextStyle(fontSize: 64, color: Colors.white54, fontWeight: FontWeight.w700),
                ),
              ),
              if (blurred)
                Container(color: Colors.white.withOpacity(0.7))
              else
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                    ),
                  ),
                ),
              if (!blurred)
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_names[i % _names.length]}, ${21 + i}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16),
                      ),
                      Text('${3 + i} km away', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              if (!blurred)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('🌹', style: TextStyle(fontSize: 14)),
                  ),
                ),
              if (blurred)
                const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.lock_outline, size: 32, color: AppColors.primary),
                      SizedBox(height: 8),
                      Text('Get Premium\nto see', textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
