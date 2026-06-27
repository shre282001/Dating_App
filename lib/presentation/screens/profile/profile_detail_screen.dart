import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/user_entity.dart';
import '../../widgets/profile/compliment_bottom_sheet.dart';

class ProfileDetailScreen extends StatefulWidget {
  final UserEntity user;

  const ProfileDetailScreen({super.key, required this.user});

  @override
  State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
}

class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(child: _buildHeroImage(context)),
              SliverToBoxAdapter(child: _buildStatsRow()),
              SliverToBoxAdapter(child: _buildAboutSection()),
              SliverToBoxAdapter(child: _buildBasicsSection()),
              SliverToBoxAdapter(child: _buildDatingGoalSection()),
              SliverToBoxAdapter(child: _buildSecondaryPhoto()),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
          // Back button
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios_rounded, size: 18, color: AppColors.textDark),
              ),
            ),
          ),
          // Rose float button
          Positioned(
            right: 16,
            bottom: 100,
            child: _RoseFloat(onTap: () {
              _showComplimentSheet(context);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.55,
          width: double.infinity,
          child: CachedNetworkImage(
            imageUrl: widget.user.profileImageUrl,
            fit: BoxFit.cover,
          ),
        ),
        // Gradient
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.6, 1.0],
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              ),
            ),
          ),
        ),
        // Name/info overlay
        Positioned(
          bottom: 20,
          left: 18,
          right: 18,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (widget.user.isOnline)
                    Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: const BoxDecoration(color: AppColors.online, shape: BoxShape.circle),
                    ),
                  Text(
                    '${widget.user.displayName}  ${widget.user.age}',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                    child: const Icon(Icons.check, size: 14, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 14, color: Colors.white70),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.user.city} · ${widget.user.distanceKm.toInt()} km away',
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.work_outline, size: 14, color: Colors.white70),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.user.occupation} · ${widget.user.height}',
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.favorite_outline, size: 14, color: Colors.white70),
                  const SizedBox(width: 4),
                  Text(widget.user.relationshipGoal,
                      style: const TextStyle(fontSize: 13, color: Colors.white70)),
                ],
              ),
            ],
          ),
        ),
        // Drag handle
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 24,
            decoration: const BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatBadge(color: AppColors.matchBlue, label: '${widget.user.matchPercent.toInt()}% Match'),
          _StatBadge(color: AppColors.trustGreen, label: '${widget.user.trustPercent.toInt()}% Trust'),
          _StatBadge(color: AppColors.replyOrange, label: widget.user.replyTime),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ABOUT', style: AppTextStyles.label),
          const SizedBox(height: 10),
          Text(
            'Building products by day, planning my next trek by night. Looking for someone equally driven and equally curious.',
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }

  Widget _buildBasicsSection() {
    final basics = [
      {'icon': Icons.cake_outlined, 'label': 'Age', 'value': '${widget.user.age} years old', 'sub': '19 feb 1999'},
      {'icon': Icons.height_outlined, 'label': 'Height', 'value': widget.user.height, 'sub': ''},
      {'icon': Icons.location_city_outlined, 'label': 'Lives in', 'value': widget.user.city, 'sub': widget.user.country},
      {'icon': Icons.favorite_outline, 'label': 'Love language', 'value': 'Compliment', 'sub': 'Words of affirmation'},
      {'icon': Icons.temple_buddhist_outlined, 'label': 'Religion', 'value': 'Hindu', 'sub': ''},
      {'icon': Icons.pets_outlined, 'label': 'Pets', 'value': 'Cat parent', 'sub': ''},
      {'icon': Icons.bedtime_outlined, 'label': 'Sleep', 'value': 'Night Owl', 'sub': ''},
    ];

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('THE BASICS', style: AppTextStyles.label),
          const SizedBox(height: 12),
          ...basics.map((item) => _BasicRow(
            icon: item['icon'] as IconData,
            label: item['label'] as String,
            value: item['value'] as String,
            sub: item['sub'] as String,
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildDatingGoalSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'DATING GOAL',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white70, letterSpacing: 0.8),
            ),
            const SizedBox(height: 8),
            Text(
              widget.user.relationshipGoal,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white),
            ),
            const SizedBox(height: 6),
            const Text(
              'No pressure, no timelines — just looking for the right person to build something real with.',
              style: TextStyle(fontSize: 13, color: Colors.white70, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryPhoto() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CachedNetworkImage(
          imageUrl: widget.user.thumbnailUrl.replaceAll('thumbnail', 'large'),
          width: double.infinity,
          height: 280,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  void _showComplimentSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ComplimentBottomSheet(user: widget.user),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final Color color;
  final String label;

  const _StatBadge({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

class _BasicRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String sub;

  const _BasicRow({required this.icon, required this.label, required this.value, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textLight),
          const SizedBox(width: 12),
          Text(label, style: AppTextStyles.body.copyWith(color: AppColors.textMedium)),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: AppTextStyles.bodyMedium),
              if (sub.isNotEmpty)
                Text(sub, style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoseFloat extends StatelessWidget {
  final VoidCallback onTap;
  const _RoseFloat({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 3))],
        ),
        child: const Center(child: Text('🌹', style: TextStyle(fontSize: 24))),
      ),
    );
  }
}
