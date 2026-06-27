import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/user_entity.dart';

class ProfileCard extends StatelessWidget {
  final UserEntity user;
  final VoidCallback onTap;
  final VoidCallback onRose;

  const ProfileCard({
    super.key,
    required this.user,
    required this.onTap,
    required this.onRose,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            CachedNetworkImage(
              imageUrl: user.profileImageUrl,
              fit: BoxFit.cover,
              placeholder: (ctx, url) => Container(
                color: const Color(0xFF2A2A2A),
                child: const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ),
              errorWidget: (ctx, url, err) => Container(
                color: const Color(0xFF2A2A2A),
                child: const Icon(Icons.person, size: 80, color: Colors.white30),
              ),
            ),

            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.5, 1.0],
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.85),
                  ],
                ),
              ),
            ),

            // Top controls
            Positioned(
              top: 16,
              left: 16,
              child: _CircleButton(icon: Icons.replay_rounded, onTap: () {}),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: _CircleButton(icon: Icons.more_vert, onTap: () {}),
            ),

            // Bottom info
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Stats chips
                    Row(
                      children: [
                        _StatChip(
                          color: AppColors.matchBlue,
                          label: '${user.matchPercent.toInt()}% Match',
                        ),
                        const SizedBox(width: 8),
                        _StatChip(
                          color: AppColors.trustGreen,
                          label: '${user.trustPercent.toInt()}% Trust',
                        ),
                        const SizedBox(width: 8),
                        _StatChip(
                          color: AppColors.replyOrange,
                          label: user.replyTime,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Name & age
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (user.isOnline)
                          Container(
                            width: 10,
                            height: 10,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: const BoxDecoration(
                              color: AppColors.online,
                              shape: BoxShape.circle,
                            ),
                          ),
                        Text(
                          '${user.displayName}  ${user.age}',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check, size: 14, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // Location
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 14, color: Colors.white70),
                        const SizedBox(width: 4),
                        Text(
                          '${user.city} · ${user.distanceKm.toInt()} km away',
                          style: const TextStyle(fontSize: 13, color: Colors.white70),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    // Occupation
                    Row(
                      children: [
                        const Icon(Icons.work_outline, size: 14, color: Colors.white70),
                        const SizedBox(width: 4),
                        Text(
                          '${user.occupation} · ${user.height}',
                          style: const TextStyle(fontSize: 13, color: Colors.white70),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    // Relationship goal
                    Row(
                      children: [
                        const Icon(Icons.favorite_outline, size: 14, color: Colors.white70),
                        const SizedBox(width: 4),
                        Text(
                          user.relationshipGoal,
                          style: const TextStyle(fontSize: 13, color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Rose button
            Positioned(
              bottom: 20,
              right: 18,
              child: GestureDetector(
                onTap: onRose,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 2))],
                  ),
                  child: const Center(
                    child: Text('🌹', style: TextStyle(fontSize: 22)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final Color color;
  final String label;

  const _StatChip({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.45),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
