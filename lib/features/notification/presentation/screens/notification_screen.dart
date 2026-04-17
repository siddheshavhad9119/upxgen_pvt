// lib/features/common/notification/presentation/screens/notification_screen.dart
//
// Matches Kotlin image exactly:
//  • Blue rounded AppBar + back arrow + "Notification"
//  • Each card:
//    - Emoji icon + bold title (multiline)
//    - Body text truncated (Read More / Read Less — blue)
//    - Orange dot (right side) = unread indicator
//    - AppAssets.history calendar icon + datetime (bottom-left)
//  • White background, cards with shadow

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────

class _Notification {
  final String emoji, title, body, dateTime;
  bool         isRead;

  _Notification({
    required this.emoji,
    required this.title,
    required this.body,
    required this.dateTime,
    this.isRead = false,
  });
}

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  final List<_Notification> _notifications = [
    _Notification(
      emoji:    '⚡',
      title:    'Today is the Day – Hackathon Begins!',
      body:     "Be ready to code, create, and compete. Don't miss this opportunity to showcase your skills and win exciting prizes.",
      dateTime: '15-04-2026 10:35 AM',
      isRead:   false,
    ),
    _Notification(
      emoji:    '🚀',
      title:    "Be Ready for Tomorrow's Hackathon!",
      body:     "Don't miss this opportunity ❗\nCome prepared with your ideas & energy and make the most of this incredible experience.",
      dateTime: '14-04-2026 10:31 PM',
      isRead:   false,
    ),
    _Notification(
      emoji:    '',
      title:    'Hackathon Alert! ⚠️',
      body:     'We are excited to announce our upcoming Hackathon! 🎉 ...',
      dateTime: '13-04-2026 02:32 PM',
      isRead:   false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── AppBar ───────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft:  Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 3)),
              ],
            ),
            padding: EdgeInsets.only(
              top:    MediaQuery.of(context).padding.top + 12,
              bottom: 16,
              left:   8,
              right:  16,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back,
                      color: scheme.onPrimary, size: 24),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Text('Notification',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Notification list ────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
              itemCount: _notifications.length,
              itemBuilder: (_, i) =>
                  _NotificationCard(
                    notification: _notifications[i],
                    onTap: () => setState(
                            () => _notifications[i].isRead = true),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// NOTIFICATION CARD — stateful Read More/Less
// ─────────────────────────────────────────────

class _NotificationCard extends StatefulWidget {
  final _Notification notification;
  final VoidCallback  onTap;

  const _NotificationCard({
    required this.notification,
    required this.onTap,
  });

  @override
  State<_NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<_NotificationCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final n      = widget.notification;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Title row: emoji + title + orange unread dot ────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Emoji + bold title
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: DefaultTextStyle.of(context).style,
                      children: [
                        if (n.emoji.isNotEmpty)
                          TextSpan(
                            text: '${n.emoji} ',
                            style: const TextStyle(fontSize: 16),
                          ),
                        TextSpan(
                          text: n.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Orange unread dot
                if (!n.isRead)
                  Container(
                    width: 12, height: 12,
                    margin: const EdgeInsets.only(top: 4),
                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 8),

            // ── Body text with Read More / Read Less ─────────────────────
            Text(
              n.body,
              maxLines: _expanded ? null : 2,
              overflow: _expanded
                  ? TextOverflow.visible
                  : TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.5),
            ),

            const SizedBox(height: 6),

            // Read More / Read Less
            GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              child: Text(
                _expanded ? 'Read Less' : 'Read More',
                style: TextStyle(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14),
              ),
            ),

            const SizedBox(height: 10),

            // ── DateTime row: AppAssets.history + date ───────────────────
            Row(
              children: [
                Image.asset(
                  AppAssets.history,
                  width: 20, height: 20,
                  color: Colors.black87,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.calendar_month,
                    size: 20,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  n.dateTime,
                  style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}