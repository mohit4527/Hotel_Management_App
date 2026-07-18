import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final _msgCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  bool _isThinking = false;

  final List<_AiMessage> _messages = [
    _AiMessage(
      text:
          'Hi! I\'m StayAI Assistant 🏠\n\nI can help you find the perfect room, suggest roommates, predict rent trends, and answer all your property questions. How can I help you today?',
      isAi: true,
    ),
  ];

  final List<String> _suggestions = [
    '🏠 Find rooms under ₹10,000 in Bangalore',
    '👥 Suggest roommates for me',
    '📊 Rent trends in Koramangala',
    '✅ Best PGs near Whitefield',
    '💡 Tips for first-time tenants',
    '📍 Nearby amenities for my area',
  ];

  void _sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(_AiMessage(text: text, isAi: false));
      _msgCtrl.clear();
      _isThinking = true;
    });
    _scrollToBottom();

    // Simulate AI response
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    final response = _getAiResponse(text);
    setState(() {
      _isThinking = false;
      _messages.add(_AiMessage(text: response, isAi: true));
    });
    _scrollToBottom();
  }

  String _getAiResponse(String query) {
    final q = query.toLowerCase();
    if (q.contains('room') || q.contains('flat') || q.contains('pg')) {
      return '🏠 Based on your preferences, I found 12 matching properties!\n\n**Top Picks:**\n• Sunshine PG, Koramangala - ₹8,500/mo ⭐4.8\n• Green Valley Hostel, HSR - ₹7,200/mo ⭐4.6\n• Urban Stay, Indiranagar - ₹12,000/mo ⭐4.9\n\nWould you like me to filter by budget, location, or amenities?';
    } else if (q.contains('roommate')) {
      return '👥 I found 8 compatible roommates for you!\n\n**Best Matches:**\n• Rahul (IT Professional, 92% match) - Budget ₹8-10K\n• Priya (Student, 88% match) - Budget ₹6-8K\n• Amit (Working, 85% match) - Budget ₹10-12K\n\nCompatibility is based on lifestyle, budget, and location preferences.';
    } else if (q.contains('rent') || q.contains('price') || q.contains('trend')) {
      return '📊 **Rent Trends in Bangalore (2025):**\n\n• Koramangala: ₹12,000-25,000/mo (+8% YoY)\n• HSR Layout: ₹10,000-20,000/mo (+6% YoY)\n• Whitefield: ₹8,000-18,000/mo (+5% YoY)\n• Electronic City: ₹6,000-14,000/mo (+4% YoY)\n\n💡 Best time to rent: Jan-Feb (lower demand)';
    } else if (q.contains('tip') || q.contains('advice')) {
      return '💡 **Tips for First-Time Tenants:**\n\n1. Always verify the owner\'s identity\n2. Get a proper rent agreement\n3. Document property condition before moving in\n4. Check water, electricity, and internet\n5. Understand the notice period\n6. Keep all payment receipts\n7. Use StayAI\'s KYC verification for safety\n\nNeed help with any specific step?';
    }
    return '🤖 I understand you\'re asking about "${query}". Let me help!\n\nI can assist with:\n• 🏠 Finding rooms & PGs\n• 👥 Roommate matching\n• 📊 Rent predictions\n• 📍 Area recommendations\n• 💰 Budget optimization\n\nWhat would you like to explore?';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.auto_awesome_rounded,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('StayAI Assistant', style: AppTextStyles.titleSmall),
                Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text('Online',
                        style: AppTextStyles.caption
                            .copyWith(color: AppColors.success)),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => setState(() {
              _messages.clear();
              _messages.add(_AiMessage(
                text:
                    'Hi! I\'m StayAI Assistant 🏠\n\nHow can I help you today?',
                isAi: true,
              ));
            }),
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isThinking ? 1 : 0),
              itemBuilder: (context, i) {
                if (i == _messages.length && _isThinking) {
                  return _ThinkingBubble();
                }
                return _AiBubble(message: _messages[i])
                    .animate()
                    .fadeIn(duration: 300.ms)
                    .slideY(begin: 0.1, end: 0);
              },
            ),
          ),

          // Suggestions (show only at start)
          if (_messages.length <= 1)
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _suggestions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) => GestureDetector(
                  onTap: () => _sendMessage(_suggestions[i]),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                          color: AppColors.primary.withOpacity(0.2)),
                    ),
                    child: Text(
                      _suggestions[i],
                      style: AppTextStyles.labelMedium
                          .copyWith(color: AppColors.primary),
                    ),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 8),

          // Input
          Container(
            padding: EdgeInsets.only(
              left: 12,
              right: 12,
              top: 8,
              bottom: MediaQuery.of(context).padding.bottom + 8,
            ),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
              border: Border(
                top: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkInputFill
                          : AppColors.lightInputFill,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder,
                      ),
                    ),
                    child: TextField(
                      controller: _msgCtrl,
                      decoration: InputDecoration(
                        hintText: 'Ask me anything...',
                        hintStyle: AppTextStyles.bodyMedium
                            .copyWith(color: AppColors.lightTextHint),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                        isDense: true,
                      ),
                      style: AppTextStyles.bodyMedium,
                      onSubmitted: _sendMessage,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _sendMessage(_msgCtrl.text),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: const BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AiBubble extends StatelessWidget {
  final _AiMessage message;
  const _AiBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: message.isAi
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: [
          if (message.isAi) ...[
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.auto_awesome_rounded,
                  color: Colors.white, size: 16),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: message.isAi ? null : AppColors.primaryGradient,
                color: message.isAi
                    ? (isDark ? AppColors.darkCard : AppColors.lightInputFill)
                    : null,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(message.isAi ? 4 : 18),
                  bottomRight: Radius.circular(message.isAi ? 18 : 4),
                ),
              ),
              child: Text(
                message.text,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: message.isAi
                      ? Theme.of(context).textTheme.bodyLarge?.color
                      : Colors.white,
                  height: 1.6,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThinkingBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.auto_awesome_rounded,
                color: Colors.white, size: 16),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightInputFill,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Dot(delay: 0),
                const SizedBox(width: 4),
                _Dot(delay: 200),
                const SizedBox(width: 4),
                _Dot(delay: 400),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatefulWidget {
  final int delay;
  const _Dot({required this.delay});

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _anim = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: 8,
        height: 8 + (_anim.value * 4),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.4 + _anim.value * 0.6),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class _AiMessage {
  final String text;
  final bool isAi;
  _AiMessage({required this.text, required this.isAi});
}
