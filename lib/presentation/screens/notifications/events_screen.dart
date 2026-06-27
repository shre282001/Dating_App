import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All  56', 'Likes & roses', 'Matches', 'Gifts', 'Dates'];

  final List<_NotificationItem> _notifications = [
    _NotificationItem(
      name: 'Dev', age: 27, action: 'sent you a Rose',
      message: '"Your trekking photos sold me — let\'s swap trail stories."',
      timeAgo: '12 min ago', type: NotifType.rose, actionLabel: 'View profile',
    ),
    _NotificationItem(
      name: 'Arjun', age: 28, action: 'complimented your About',
      message: '"Equally driven and equally curious — that line got me."',
      timeAgo: '3 h ago', type: NotifType.compliment, actionLabel: '',
    ),
    _NotificationItem(
      name: 'Aanya', age: 25, action: 'It\'s a match with',
      message: 'You both liked each other. Say hello before the spark fades.',
      timeAgo: '40 min ago', type: NotifType.match, actionLabel: 'Send a message',
      isMatch: true,
    ),
    _NotificationItem(
      name: 'Elena', age: 23, action: 'sent you a message',
      message: '"Haha okay that café pick was elite. When are you free?"',
      timeAgo: '1 h ago', type: NotifType.message, actionLabel: '',
    ),
    _NotificationItem(
      name: 'Kabir', age: 0, action: 'approved your date request',
      message: 'Coffee at Blue Tokai · Today, 7:00 PM · Koregaon Park',
      timeAgo: '2 h ago', type: NotifType.date, actionLabel: 'Open chat',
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
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Notifications', style: AppTextStyles.h1),
                      Text('9 new updates', style: AppTextStyles.caption),
                    ],
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text('Mark all read', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 14)),
                  ),
                ],
              ),
            ),

            // Filter chips
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final f = _filters[i];
                  final isSelected = i == 0 ? _selectedFilter == 'All' : _selectedFilter == f;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = i == 0 ? 'All' : f),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: i == 0 && _selectedFilter == 'All' ? AppColors.textDark : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: i == 0 && _selectedFilter == 'All' ? AppColors.textDark : AppColors.divider),
                      ),
                      child: Text(
                        f,
                        style: TextStyle(
                          color: i == 0 && _selectedFilter == 'All' ? Colors.white : AppColors.textDark,
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text('TODAY', style: AppTextStyles.label),
            ),
            const SizedBox(height: 8),

            // Notifications
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _notifications.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) => _NotifCard(item: _notifications[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum NotifType { rose, compliment, match, message, date }

class _NotificationItem {
  final String name;
  final int age;
  final String action;
  final String message;
  final String timeAgo;
  final NotifType type;
  final String actionLabel;
  final bool isMatch;

  _NotificationItem({
    required this.name, required this.age, required this.action,
    required this.message, required this.timeAgo, required this.type,
    required this.actionLabel, this.isMatch = false,
  });
}

class _NotifCard extends StatelessWidget {
  final _NotificationItem item;
  static const List<Color> _colors = [
    Color(0xFF9B59B6), Color(0xFF3498DB), Color(0xFF2ECC71),
    Color(0xFFE74C3C), Color(0xFFF39C12),
  ];

  const _NotifCard({required this.item});

  IconData get _typeIcon {
    switch (item.type) {
      case NotifType.rose: return Icons.local_florist;
      case NotifType.compliment: return Icons.chat_bubble;
      case NotifType.match: return Icons.favorite;
      case NotifType.message: return Icons.message;
      case NotifType.date: return Icons.calendar_today;
    }
  }

  Color get _typeColor {
    switch (item.type) {
      case NotifType.rose: return AppColors.primary;
      case NotifType.compliment: return AppColors.primary;
      case NotifType.match: return AppColors.trustGreen;
      case NotifType.message: return AppColors.matchBlue;
      case NotifType.date: return AppColors.replyOrange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _colors[item.type.index % _colors.length],
                ),
                child: Center(
                  child: item.type == NotifType.date
                      ? const Icon(Icons.calendar_today, color: Colors.white, size: 22)
                      : Text(item.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 20)),
                ),
              ),
              Positioned(
                bottom: -4,
                right: -4,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: _typeColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(_typeIcon, size: 12, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.body,
                    children: [
                      if (item.isMatch)
                        TextSpan(text: '${item.action} ')
                      else
                        TextSpan(text: '', style: const TextStyle()),
                      TextSpan(
                        text: item.age > 0 ? '${item.name}, ${item.age}' : item.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      if (!item.isMatch)
                        TextSpan(text: ' ${item.action}'),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(item.message, style: AppTextStyles.caption.copyWith(fontStyle: FontStyle.italic)),
                const SizedBox(height: 4),
                Text(item.timeAgo, style: AppTextStyles.caption),
                if (item.actionLabel.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 0,
                    ),
                    child: Text(item.actionLabel, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  ),
                ],
              ],
            ),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}
