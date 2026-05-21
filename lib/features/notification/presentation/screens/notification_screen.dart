// lib/features/notification/presentation/screens/notification_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/notification/data/models/notification_response.dart';
import 'package:upxgen/features/notification/presentation/controllers/notification_controller.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {

  // ── Credential helpers ────────────────────────────────────────────────────
  String get _key => AppPrefs.instance.encryptionKey;
  String get _iv  => AppPrefs.instance.encryptionIv;

  String get _userId {
    final raw = AppPrefs.instance.userId;
    if (raw.isEmpty) return '';
    try {
      return AESUtil.decrypt(
        base64Encrypted: raw,
        base64Key: _key,
        base64Iv:  _iv,
      );
    } catch (_) {
      return raw;
    }
  }

  String get _roleId {
    final raw = AppPrefs.instance.roleId;
    if (raw.isEmpty) return '';
    try {
      return AESUtil.decrypt(
        base64Encrypted: raw,
        base64Key: _key,
        base64Iv:  _iv,
      );
    } catch (_) {
      return raw;
    }
  }

  // ── Lifecycle ─────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchList());
  }

  Future<void> _fetchList() async {
    await ref
        .read(notificationControllerProvider.notifier)
        .fetchNotificationList(userId: _userId);
  }

  // ── Tap: mark read (fire-and-forget) then navigate ────────────────────────
  Future<void> _onTap(NotificationData n) async {
    if (n.isRead == '0') {
      ref
          .read(notificationControllerProvider.notifier)
          .markAsRead(
        userId:         _userId,
        notificationId: n.id,
        senderId:       n.senderId,
      )
          .then((_) => _fetchList());
    }
    _navigate(n);
  }

  // ══════════════════════════════════════════════════════════════════════════
  // NAVIGATION — mirrors NotificationAdapter.kt exactly
  // ══════════════════════════════════════════════════════════════════════════
  void _navigate(NotificationData n) {
    final type      = n.notificationType.trim();
    final challId   = n.challengeId.trim();
    final challType = n.challengeType.trim().toLowerCase();
    final status    = n.currentStatus.trim().toLowerCase();

    switch (type) {

      case 'send_chat_message':
      case 'final_submit_challenge':
      case 'final_accept_challenge':
        context.push(AppRoutes.chat, extra: {
          'receiverId':    n.receiverId,
          'receiverName':  n.name,
          'receiverImage': n.profileImage,
          'currentUserId': _userId,
        });
        return;

      case 'new_job_post':
        context.push(AppRoutes.jobDetail);
        return;

      case 'job_post':
      case 'employee_list':
      case 'apply_job':
      case 'accept_job_request':
      case 'job_request':
      case 'reject_job_request':
        context.push(AppRoutes.opportunities);
        return;

      case 'mentor_list':
      case 'accept_mentor':
      case 'new_mentorship_request':
      case 'reject_mentor':
        context.push(AppRoutes.mentorList);
        return;

      case 'challenge':
        context.push(AppRoutes.challengeTypeList);
        return;

      case 'add_challenge':
      case 'apply_challenge':
      case 'all_reject_challenge':
      case 'reject_challenge':
      case 'accept_challenge':
      case 'review_document':
      case 'final_reject_challenge':
        context.push('${AppRoutes.challengeDetail}?title=$challId');
        return;

      case 'add_rating':
        if (challType.isNotEmpty) {
          context.push('${AppRoutes.challengeDetail}?title=$challId');
        }
        return;

      case 'community':
        context.push(AppRoutes.communityList);
        return;

      case 'question_answered':
        context.push(
          '${AppRoutes.questionList}'
              '?name=${Uri.encodeComponent(n.question)}',
        );
        return;

      case 'new_question':
        context.push(AppRoutes.communityList);
        return;

      case 'competitions':
        context.push(AppRoutes.competitions);
        return;

      case 'redeem_coins':
        context.push(AppRoutes.coinRewards);
        return;

      case 'story_post':
      case 'add_story_post':
      case 'network':
      case 'network_list':
      case 'send_request':
      case 'accept_request':
      case 'select_by_employer':
      case 'version_code_notification':
        context.go(AppRoutes.home);
        return;

      default:
        return;
    }
  }

  // ══════════════════════════════════════════════════════════════════════════
  // BUILD
  // ══════════════════════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final state  = ref.watch(notificationControllerProvider);
    final items  = state.valueOrNull?.data ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // ── AppBar ────────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft:  Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
              ],
            ),
            padding: EdgeInsets.only(
              top:    MediaQuery.of(context).padding.top + 12,
              bottom: 16, left: 8, right: 16,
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
                Text(
                  'Notification',
                  style: context.textTheme.titleLarge
                      ?.copyWith(color: scheme.onPrimary),
                ),
              ],
            ),
          ),

          // ── Body ──────────────────────────────────────────────────────────
          Expanded(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : state.hasError
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Failed to load notifications',
                      style: context.textTheme.bodyMedium),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _fetchList,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            )
                : items.isEmpty
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_off_outlined,
                      size: 64, color: Colors.grey[300]),
                  const SizedBox(height: 12),
                  Text(
                    'No notifications yet',
                    style: context.textTheme.bodyMedium
                        ?.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            )
                : RefreshIndicator(
              onRefresh: _fetchList,
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 16),
                itemCount: items.length,
                itemBuilder: (_, i) => _NotificationCard(
                  notification: items[i],
                  onTap: () => _onTap(items[i]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// NOTIFICATION CARD
// ═════════════════════════════════════════════════════════════════════════════
class _NotificationCard extends StatefulWidget {
  final NotificationData notification;
  final VoidCallback      onTap;
  const _NotificationCard({required this.notification, required this.onTap});

  @override
  State<_NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<_NotificationCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final scheme   = context.colorScheme;
    final n        = widget.notification;
    final isUnread = n.isRead == '0';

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
              color:      Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset:     const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Title + unread orange dot ──────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    n.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize:   15,
                      color:      Colors.black87,
                    ),
                  ),
                ),
                if (isUnread) ...[
                  const SizedBox(width: 8),
                  Container(
                    width: 12, height: 12,
                    margin: const EdgeInsets.only(top: 4),
                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 8),

            // ── Message + Read More / Less ─────────────────────────────────
            Text(
              n.message,
              maxLines: _expanded ? null : 2,
              overflow: _expanded
                  ? TextOverflow.visible
                  : TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color:    Colors.grey[600],
                height:   1.5,
              ),
            ),

            if (n.message.isNotEmpty)
              GestureDetector(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    _expanded ? 'Read Less' : 'Read More',
                    style: TextStyle(
                      color:      scheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize:   14,
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 10),

            // ── Date row ──────────────────────────────────────────────────
            Row(
              children: [
                Image.asset(
                  AppAssets.history,
                  width: 20, height: 20,
                  color: Colors.black87,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.calendar_month,
                    size: 20, color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  n.createdAt,
                  style: const TextStyle(
                      fontSize: 13, color: Colors.black87),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}