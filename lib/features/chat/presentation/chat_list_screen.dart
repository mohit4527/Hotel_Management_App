import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../routes/app_routes.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  final List<_ChatPreview> _chats = [
    _ChatPreview(
      id: '1',
      name: 'Rahul Sharma',
      lastMessage: 'Is the room still available?',
      time: '2m',
      unread: 3,
      isOnline: true,
    ),
    _ChatPreview(
      id: '2',
      name: 'Priya Patel',
      lastMessage: 'I\'ll visit tomorrow at 11 AM',
      time: '1h',
      unread: 0,
      isOnline: false,
    ),
    _ChatPreview(
      id: '3',
      name: 'Amit Kumar',
      lastMessage: 'Can you reduce the rent by ₹500?',
      time: '3h',
      unread: 1,
      isOnline: true,
    ),
    _ChatPreview(
      id: '4',
      name: 'Sneha Reddy',
      lastMessage: 'Thank you! I\'ll take the room.',
      time: 'Yesterday',
      unread: 0,
      isOnline: false,
    ),
    _ChatPreview(
      id: '5',
      name: 'Vikram Singh',
      lastMessage: 'What are the house rules?',
      time: 'Yesterday',
      unread: 0,
      isOnline: false,
    ),
    _ChatPreview(
      id: '6',
      name: 'Ananya Gupta',
      lastMessage: 'Sent a photo',
      time: '2 days',
      unread: 0,
      isOnline: true,
      isMedia: true,
    ),
  ];

  List<_ChatPreview> get _filtered => _query.isEmpty
      ? _chats
      : _chats
          .where((c) => c.name.toLowerCase().contains(_query.toLowerCase()))
          .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SearchTextField(
              hint: 'Search conversations...',
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _query = v),
            ),
          ),

          // AI Chat Banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, AppRoutes.aiAssistant),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.auto_awesome_rounded,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'StayAI Assistant',
                            style: AppTextStyles.titleSmall
                                .copyWith(color: Colors.white),
                          ),
                          Text(
                            'Ask me anything about rooms & PGs',
                            style: AppTextStyles.caption
                                .copyWith(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        color: Colors.white, size: 14),
                  ],
                ),
              ),
            ),
          ),

          // Chat List
          Expanded(
            child: _filtered.isEmpty
                ? const EmptyState(
                    title: 'No conversations',
                    subtitle: 'Start chatting with property owners',
                    icon: Icons.chat_bubble_outline_rounded,
                  )
                : ListView.separated(
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, indent: 80, endIndent: 16),
                    itemBuilder: (context, i) {
                      final chat = _filtered[i];
                      return _ChatTile(
                        chat: chat,
                        onTap: () => Navigator.pushNamed(context, '/chat/${chat.id}?name=${chat.name}'),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final _ChatPreview chat;
  final VoidCallback onTap;
  const _ChatTile({required this.chat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = AppHelpers.getAvatarColor(chat.name);
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Stack(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                AppHelpers.getInitials(chat.name),
                style: AppTextStyles.titleLarge.copyWith(color: color),
              ),
            ),
          ),
          if (chat.isOnline)
            Positioned(
              bottom: 1,
              right: 1,
              child: Container(
                width: 13,
                height: 13,
                decoration: BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              chat.name,
              style: AppTextStyles.titleSmall.copyWith(
                fontWeight:
                    chat.unread > 0 ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
          Text(
            chat.time,
            style: AppTextStyles.caption.copyWith(
              color: chat.unread > 0
                  ? AppColors.primary
                  : AppColors.lightTextHint,
              fontWeight:
                  chat.unread > 0 ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
      subtitle: Row(
        children: [
          if (chat.isMedia)
            const Icon(Icons.image_outlined,
                size: 14, color: AppColors.lightTextSecondary),
          Expanded(
            child: Text(
              chat.lastMessage,
              style: AppTextStyles.bodySmall.copyWith(
                color: chat.unread > 0
                    ? Theme.of(context).textTheme.bodyMedium?.color
                    : AppColors.lightTextSecondary,
                fontWeight:
                    chat.unread > 0 ? FontWeight.w500 : FontWeight.w400,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (chat.unread > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${chat.unread}',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChatPreview {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final int unread;
  final bool isOnline;
  final bool isMedia;

  _ChatPreview({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unread,
    required this.isOnline,
    this.isMedia = false,
  });
}

