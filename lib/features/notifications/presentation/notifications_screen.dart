import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/empty_state.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_NotifItem> _all = [
    _NotifItem(
      icon: Icons.home_rounded,
      color: AppColors.primary,
      title: 'New Property Match',
      body: 'A new 2BHK flat in Koramangala matches your preferences.',
      time: '2 min ago',
      isRead: false,
      type: 'property',
    ),
    _NotifItem(
      icon: Icons.payment_rounded,
      color: AppColors.success,
      title: 'Rent Payment Received',
      body: '₹12,000 received from Rahul Sharma for Room 204.',
      time: '1 hr ago',
      isRead: false,
      type: 'rent',
    ),
    _NotifItem(
      icon: Icons.people_rounded,
      color: AppColors.secondary,
      title: 'Roommate Request',
      body: 'Priya Patel wants to connect as a roommate.',
      time: '3 hr ago',
      isRead: true,
      type: 'roommate',
    ),
    _NotifItem(
      icon: Icons.verified_rounded,
      color: AppColors.success,
      title: 'KYC Approved',
      body: 'Your Aadhaar verification has been approved.',
      time: 'Yesterday',
      isRead: true,
      type: 'verification',
    ),
    _NotifItem(
      icon: Icons.chat_bubble_rounded,
      color: AppColors.accent,
      title: 'New Message',
      body: 'Amit Kumar: "Is the room still available?"',
      time: 'Yesterday',
      isRead: true,
      type: 'chat',
    ),
    _NotifItem(
      icon: Icons.warning_rounded,
      color: AppColors.warning,
      title: 'Rent Due Reminder',
      body: 'Your rent of ₹8,500 is due in 3 days.',
      time: '2 days ago',
      isRead: true,
      type: 'rent',
    ),
    _NotifItem(
      icon: Icons.star_rounded,
      color: AppColors.warning,
      title: 'New Review',
      body: 'Someone left a 5-star review on your property.',
      time: '3 days ago',
      isRead: true,
      type: 'property',
    ),
  ];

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
    final unread = _all.where((n) => !n.isRead).toList();
    final rent = _all.where((n) => n.type == 'rent').toList();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Notifications',
        actions: [
          TextButton(
            onPressed: () => setState(() {
              for (var n in _all) {
                n.isRead = true;
              }
            }),
            child: Text(
              'Mark all read',
              style: AppTextStyles.labelMedium
                  .copyWith(color: AppColors.primary),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'All (${_all.length})'),
            Tab(text: 'Unread (${unread.length})'),
            Tab(text: 'Rent'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _NotifList(items: _all),
          unread.isEmpty
              ? const EmptyState(
                  title: 'All caught up!',
                  subtitle: 'No unread notifications',
                  icon: Icons.notifications_none_rounded,
                )
              : _NotifList(items: unread),
          _NotifList(items: rent),
        ],
      ),
    );
  }
}

class _NotifList extends StatelessWidget {
  final List<_NotifItem> items;
  const _NotifList({required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const EmptyState(
        title: 'No notifications',
        subtitle: 'You\'re all caught up!',
        icon: Icons.notifications_none_rounded,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      separatorBuilder: (_, __) =>
          const Divider(height: 1, indent: 72, endIndent: 16),
      itemBuilder: (context, i) => _NotifTile(item: items[i]),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final _NotifItem item;
  const _NotifTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: item.isRead
          ? Colors.transparent
          : item.color.withOpacity(isDark ? 0.06 : 0.04),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.icon, color: item.color, size: 22),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                item.title,
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight:
                      item.isRead ? FontWeight.w500 : FontWeight.w700,
                ),
              ),
            ),
            if (!item.isRead)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: item.color,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 3),
            Text(item.body, style: AppTextStyles.bodySmall),
            const SizedBox(height: 4),
            Text(
              item.time,
              style: AppTextStyles.caption
                  .copyWith(color: AppColors.lightTextHint),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotifItem {
  final IconData icon;
  final Color color;
  final String title;
  final String body;
  final String time;
  bool isRead;
  final String type;

  _NotifItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
    required this.time,
    required this.isRead,
    required this.type,
  });
}
