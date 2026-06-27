import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Unread', 'Online', 'Nearby', 'Date Now'];

  final List<_MatchUser> _newMatches = [
    _MatchUser(name: 'Sarah', hasNew: true, imageIndex: 0),
    _MatchUser(name: 'Ariya', hasNew: false, imageIndex: 1, hasVideo: true),
    _MatchUser(name: 'Liam', hasNew: false, imageIndex: 2),
    _MatchUser(name: 'Chloe', hasNew: false, imageIndex: 3, hasVideo: true),
    _MatchUser(name: 'Dev', hasNew: false, imageIndex: 4),
  ];

  final List<_ConversationItem> _conversations = [
    _ConversationItem(
      name: 'Aanya', age: 25, matchPercent: 92,
      lastMessage: "Can't wait to see you tonight at the...",
      time: '2m', isOnline: true, progress: 1.0, progressLabel: '🎁 Gift unlocked!',
      progressColor: Colors.green, imageIndex: 0,
    ),
    _ConversationItem(
      name: 'Jordan', age: 27, matchPercent: 88,
      lastMessage: 'Typing...', isTyping: true,
      time: 'Now', isOnline: true, progress: 18 / 25, progressLabel: '18/25 for Premium Rose 🌹',
      progressColor: AppColors.primary, imageIndex: 1,
    ),
    _ConversationItem(
      name: 'Marcus', age: 29, matchPercent: 75,
      lastMessage: 'That sounds like an amazing hobby! Ho...',
      time: '1h', isOnline: false, progress: 5 / 25, progressLabel: '5/25 · Deadline 14h ⏰',
      progressColor: AppColors.primary, imageIndex: 2,
    ),
    _ConversationItem(
      name: 'Elena', age: 23, matchPercent: 95,
      lastMessage: 'You: Hey! I\'m heading over now.',
      time: '3h', isOnline: true, progress: 22 / 25, progressLabel: '22/25 for Silver Ring 💍',
      progressColor: AppColors.primary, imageIndex: 3,
    ),
    _ConversationItem(
      name: 'Rohan', age: 26, matchPercent: 81,
      lastMessage: 'That was honestly the best coffee I\'ve had',
      time: 'Yesterday', isOnline: false, progress: 0, progressLabel: '',
      progressColor: Colors.grey, imageIndex: 4,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  const Text('Messages', style: AppTextStyles.h1),
                  const Spacer(),
                  Icon(Icons.settings_outlined, color: AppColors.textMedium, size: 24),
                ],
              ),
            ),

            // Search
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppColors.textLight, size: 20),
                    SizedBox(width: 8),
                    Text('Search matches or messages', style: TextStyle(color: AppColors.textLight, fontSize: 14)),
                  ],
                ),
              ),
            ),

            // New matches
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 0, 8),
              child: Row(
                children: [
                  Text('NEW MATCHES', style: AppTextStyles.label.copyWith(color: AppColors.primary)),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text('See all →', style: AppTextStyles.caption.copyWith(color: AppColors.primary)),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 90,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _newMatches.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, i) => _MatchCircle(match: _newMatches[i]),
              ),
            ),

            // Filter tabs
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final f = _filters[i];
                  final isSelected = f == _selectedFilter;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = f),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? AppColors.primary : AppColors.divider),
                      ),
                      child: Text(
                        f,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textDark,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // Conversations
            Expanded(
              child: ListView.builder(
                itemCount: _conversations.length,
                itemBuilder: (_, i) => _ConversationTile(item: _conversations[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MatchUser {
  final String name;
  final bool hasNew;
  final bool hasVideo;
  final int imageIndex;

  _MatchUser({required this.name, required this.hasNew, required this.imageIndex, this.hasVideo = false});
}

class _MatchCircle extends StatelessWidget {
  final _MatchUser match;
  const _MatchCircle({required this.match});

  static const List<Color> _colors = [
    Color(0xFF9B59B6), Color(0xFF3498DB), Color(0xFF2ECC71),
    Color(0xFFE74C3C), Color(0xFFF39C12),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _colors[match.imageIndex % _colors.length],
                border: Border.all(color: AppColors.primary, width: 2.5),
              ),
              child: Center(
                child: Text(
                  match.name[0],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 22),
                ),
              ),
            ),
            if (match.hasNew)
              Positioned(
                top: -2,
                right: -2,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                  child: const Text('NEW', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                ),
              ),
            if (match.hasVideo)
              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                  child: const Icon(Icons.video_call, size: 12, color: Colors.white),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(match.name, style: const TextStyle(fontSize: 12, color: AppColors.textDark, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _ConversationItem {
  final String name;
  final int age;
  final int matchPercent;
  final String lastMessage;
  final String time;
  final bool isOnline;
  final bool isTyping;
  final double progress;
  final String progressLabel;
  final Color progressColor;
  final int imageIndex;

  _ConversationItem({
    required this.name,
    required this.age,
    required this.matchPercent,
    required this.lastMessage,
    required this.time,
    required this.isOnline,
    this.isTyping = false,
    required this.progress,
    required this.progressLabel,
    required this.progressColor,
    required this.imageIndex,
  });
}

class _ConversationTile extends StatelessWidget {
  final _ConversationItem item;
  static const List<Color> _colors = [
    Color(0xFF9B59B6), Color(0xFF3498DB), Color(0xFF2ECC71),
    Color(0xFFE74C3C), Color(0xFFF39C12),
  ];

  const _ConversationTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _colors[item.imageIndex % _colors.length],
                ),
                child: Center(
                  child: Text(item.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 20)),
                ),
              ),
              if (item.isOnline)
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: AppColors.online,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${item.name}, ${item.age}',
                      style: AppTextStyles.bodyMedium,
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${item.matchPercent}% Match',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.primary),
                      ),
                    ),
                    const Spacer(),
                    Text(item.time, style: AppTextStyles.caption),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  item.isTyping ? 'Typing...' : item.lastMessage,
                  style: AppTextStyles.caption.copyWith(
                    color: item.isTyping ? AppColors.primary : AppColors.textMedium,
                    fontStyle: item.isTyping ? FontStyle.italic : FontStyle.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.progress > 0) ...[
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: item.progress,
                      backgroundColor: AppColors.divider,
                      valueColor: AlwaysStoppedAnimation<Color>(item.progressColor),
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(item.progressLabel, style: AppTextStyles.caption.copyWith(fontSize: 10)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
