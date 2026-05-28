// lib/features/challenge/presentation/screens/challenge_detail_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/features/challenge/presentation/controller/challenge_details_controller.dart';
import 'package:upxgen/features/challenge/presentation/controller/challenge_controller.dart';

class ChallengeDetailScreen extends ConsumerStatefulWidget {
  final String challengeTitle;
  final String challengeId;

  const ChallengeDetailScreen({
    super.key,
    this.challengeTitle = 'ROHIT',
    required this.challengeId,
  });

  @override
  ConsumerState<ChallengeDetailScreen> createState() => _ChallengeDetailScreenState();
}

class _ChallengeDetailScreenState extends ConsumerState<ChallengeDetailScreen> {
  // ── Decrypt response field for display ─────────────────────────────────
  String _dec(String? value) {
    if (value == null || value.isEmpty) return '—';
    try {
      return AESUtil.decrypt(
        base64Encrypted: value,
        base64Key: AppPrefs.instance.encryptionKey,
        base64Iv: AppPrefs.instance.encryptionIv,
      );
    } catch (_) {
      return value;
    }
  }

  // ── Encrypt userId before sending to API ───────────────────────────────
  String get _encryptedUserId {
    final raw = AppPrefs.instance.userId;
    if (raw.isEmpty) return '';
    try {
      return AESUtil.encrypt(
        data: raw,
        base64Key: AppPrefs.instance.encryptionKey,
        base64Iv: AppPrefs.instance.encryptionIv,
      );
    } catch (_) {
      return raw;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchDetails());
  }

  void _fetchDetails() {
    ref.read(challengeDetailsControllerProvider.notifier).load(
          challengeId: widget.challengeId,
          userId: _encryptedUserId,
        );
  }

  Future<void> _refresh() async {
    _fetchDetails();
  }

  void _listenToApplyState() {
    ref.listen(applyChallengeMultipartControllerProvider, (prev, next) {
      next.whenOrNull(
        data: (response) {
          if (response != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(response.message != null && response.message!.isNotEmpty 
                    ? _dec(response.message) 
                    : 'Application submitted successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.of(context).pop(); // Close sheet
            _fetchDetails(); // Reload details
          }
        },
        error: (err, stack) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to submit: $err'),
              backgroundColor: Colors.red,
            ),
          );
        },
      );
    });
  }

  // ── Open URL helper for documents ──────────────────────────────────────
  Future<void> _openUrl(String? urlString) async {
    if (urlString == null || urlString.isEmpty) return;
    final decryptedUrl = _dec(urlString);
    try {
      await Clipboard.setData(ClipboardData(text: decryptedUrl));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Document link copied to clipboard!'),
            backgroundColor: Colors.blue,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not copy link: $e')),
        );
      }
    }
  }

  // ── Apply bottom sheet ──────────────────────────────────────────────────
  void _showApplyBottomSheet(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final TextEditingController solutionController = TextEditingController();
    final TextEditingController descController = TextEditingController();
    final List<File> selectedFiles = [];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Consumer(
          builder: (context, ref, child) {
            // Listen inside builder to support updating states
            _listenToApplyState();
            final applyState = ref.watch(applyChallengeMultipartControllerProvider);
            final isSubmitting = applyState.isLoading;

            return StatefulBuilder(
              builder: (ctx, setSheetState) {
                Future<void> pickAttachment() async {
                  try {
                    final picker = ImagePicker();
                    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
                    if (pickedFile != null) {
                      setSheetState(() {
                        selectedFiles.add(File(pickedFile.path));
                      });
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(ctx).showSnackBar(
                      SnackBar(content: Text('Error picking file: $e')),
                    );
                  }
                }

                void submitForm() {
                  if (formKey.currentState?.validate() ?? false) {
                    ref.read(applyChallengeMultipartControllerProvider.notifier).submit(
                          userId: _encryptedUserId,
                          challengeId: widget.challengeId,
                          solution: solutionController.text.trim(),
                          description: descController.text.trim(),
                          documents: selectedFiles,
                        );
                  }
                }

                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(ctx).viewInsets.bottom,
                  ),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                      child: Form(
                        key: formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Pull bar
                            Center(
                              child: Container(
                                width: 40,
                                height: 4,
                                margin: const EdgeInsets.only(bottom: 20),
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                            Text(
                              'Submit Solution',
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Provide your proposed solution details below.',
                              style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                            ),
                            const SizedBox(height: 20),

                            // Solution statement
                            Text(
                              'Proposed Solution Title *',
                              style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: solutionController,
                              enabled: !isSubmitting,
                              decoration: InputDecoration(
                                hintText: 'Enter a concise title of your solution...',
                                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.grey[300]!),
                                ),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              ),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Solution title is required';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),

                            // Solution details
                            Text(
                              'Solution Description / Explanation *',
                              style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: descController,
                              enabled: !isSubmitting,
                              maxLines: 5,
                              minLines: 3,
                              decoration: InputDecoration(
                                hintText: 'Provide detailed step-by-step description of your solution...',
                                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: Colors.grey[300]!),
                                ),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              ),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Solution description is required';
                                }
                                if (v.trim().length < 10) {
                                  return 'Please provide a more descriptive solution (min 10 chars)';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),

                            // Attachments
                            Text(
                              'Supporting Documents (Optional)',
                              style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            OutlinedButton.icon(
                              onPressed: isSubmitting ? null : pickAttachment,
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: context.colorScheme.primary),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                              icon: const Icon(Icons.add_photo_alternate_outlined),
                              label: const Text('Add Solution Proof Image'),
                            ),
                            const SizedBox(height: 12),

                            // Selected Files
                            if (selectedFiles.isNotEmpty)
                              Column(
                                children: [
                                  for (int idx = 0; idx < selectedFiles.length; idx++)
                                    Container(
                                      margin: const EdgeInsets.only(bottom: 8),
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[50],
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: Colors.grey[200]!),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.image, color: Colors.green),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              selectedFiles[idx].path.split('/').last,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(fontSize: 12),
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.cancel_outlined, color: Colors.red, size: 20),
                                            onPressed: isSubmitting
                                                ? null
                                                : () {
                                                    setSheetState(() {
                                                      selectedFiles.removeAt(idx);
                                                    });
                                                  },
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            
                            const SizedBox(height: 24),

                            // Action buttons
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: isSubmitting ? null : submitForm,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: context.colorScheme.primary,
                                  foregroundColor: context.colorScheme.onPrimary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: isSubmitting
                                    ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Submit Application',
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final asyncDetails = ref.watch(challengeDetailsControllerProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── AppBar ───────────────────────────────────────────────────────
          _appBar(context, 'Challenge Details'),

          Expanded(
            child: asyncDetails.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, color: scheme.error, size: 48),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading details: $err',
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyMedium?.copyWith(color: scheme.error),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _fetchDetails,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: scheme.primary,
                          foregroundColor: scheme.onPrimary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
              data: (response) {
                final detailsList = response?.data ?? [];
                if (detailsList.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.emoji_events_outlined, size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        const Text('Details are not available for this challenge'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _fetchDetails,
                          child: const Text('Refresh'),
                        ),
                      ],
                    ),
                  );
                }

                final details = detailsList.first;

                // Decrypt dynamic fields
                final title = _dec(details.title);
                final statement = _dec(details.proposedProblemStatement);
                final desc = _dec(details.proposedProblemDescription);
                final reward = _dec(details.reward);
                final startDate = _dec(details.startDate);
                final endDate = _dec(details.endDate);
                final appliedStatus = _dec(details.appliedStatus);

                final hasApplied = appliedStatus.toLowerCase() == 'applied';

                // Poster details
                final poster = details.postedBy.isNotEmpty ? details.postedBy.first : null;
                final posterName = _dec(poster?.name ?? 'UVK Link');
                final rating = _dec(poster?.averageRating ?? '0');
                final posterImage = _dec(poster?.image);

                return Stack(
                  children: [
                    RefreshIndicator(
                      onRefresh: _refresh,
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── Header: image + name + rating ──────────────
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: _buildAvatar(posterImage, 72),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        title,
                                        style: context.textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        posterName,
                                        style: context.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                                      ),
                                      const SizedBox(height: 8),
                                      // Red rating pill
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              rating,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 13,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Icon(Icons.star, color: Colors.white, size: 14),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // ── Problem Statement card ───────────────────────────────
                            _infoCard(
                              context,
                              title: 'Problem Statement',
                              child: Text(
                                statement,
                                style: context.textTheme.bodyMedium?.copyWith(height: 1.4),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // ── Problem Description card ─────────────────────────────
                            _infoCard(
                              context,
                              title: 'Problem Description',
                              child: Text(
                                desc,
                                style: context.textTheme.bodyMedium?.copyWith(height: 1.4),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // ── Timeline card ────────────────────────────────────────
                            _infoCard(
                              context,
                              title: 'Timeline',
                              child: Column(
                                children: [
                                  _dateRow(context, label: 'Start Date : $startDate'),
                                  Divider(color: Colors.grey[200], height: 16),
                                  _dateRow(context, label: 'End Date : $endDate'),
                                ],
                              ),
                            ),

                            const SizedBox(height: 14),

                            // ── Rewards card ─────────────────────────────────────────
                            _infoCard(
                              context,
                              title: 'Rewards',
                              child: Row(
                                children: [
                                  Image.asset(
                                    AppAssets.earning,
                                    width: 32,
                                    height: 32,
                                    color: scheme.primary.withOpacity(0.7),
                                    errorBuilder: (_, __, ___) => Icon(
                                      Icons.card_giftcard,
                                      color: scheme.primary,
                                      size: 28,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      reward,
                                      style: context.textTheme.bodySmall?.copyWith(
                                        color: Colors.grey[800],
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // ── Document section ─────────────────────────────────────
                            Text(
                              'Uploaded Documents',
                              style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Divider(color: Colors.grey[300], height: 16),
                            if (details.documents.isEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                child: Text(
                                  'No supporting documents uploaded.',
                                  style: TextStyle(color: Colors.grey[500], fontSize: 13, fontStyle: FontStyle.italic),
                                ),
                              )
                            else
                              Column(
                                children: [
                                  for (final doc in details.documents)
                                    Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[50],
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.grey[200]!),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(Icons.description, color: scheme.primary),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Text(
                                              _dec(doc.fileName),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: context.textTheme.bodyMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            icon: Icon(Icons.open_in_new, color: scheme.primary),
                                            onPressed: () => _openUrl(doc.fileUrl),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),

                            // ── Employer View: Applicants List ───────────────────────
                            if (details.appliedUsers.isNotEmpty) ...[
                              const SizedBox(height: 24),
                              Text(
                                'Applicants Solution List (${details.appliedUsers.length})',
                                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Divider(color: Colors.grey[300], height: 16),
                              Column(
                                children: [
                                  for (final user in details.appliedUsers)
                                    Container(
                                      margin: const EdgeInsets.only(bottom: 14),
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[50],
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: Colors.grey[200]!),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              ClipRRect(
                                                borderRadius: BorderRadius.circular(20),
                                                child: _buildAvatar(_dec(user.userImage), 40),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      _dec(user.userName),
                                                      style: context.textTheme.bodyMedium?.copyWith(
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),
                                                    if (user.designation != null && user.designation!.isNotEmpty)
                                                      Text(
                                                        _dec(user.designation),
                                                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: Colors.blue.withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Text(
                                                  _dec(user.appliedStatus),
                                                  style: const TextStyle(
                                                    color: Colors.blue,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            'Solution Summary:',
                                            style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            _dec(user.proposedProblemSolution),
                                            style: context.textTheme.bodySmall,
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Detailed Explanation:',
                                            style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            _dec(user.proposedProblemDescription),
                                            style: context.textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    // ── Fixed bottom action button ────────────────────────────────────────
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(0, -3),
                            ),
                          ],
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: hasApplied ? null : () => _showApplyBottomSheet(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: hasApplied ? Colors.grey[400] : scheme.primary,
                              foregroundColor: scheme.onPrimary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: hasApplied ? 0 : 2,
                            ),
                            child: Text(
                              hasApplied ? 'Already Applied' : 'Apply Now',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ── Info card with blue title + divider ───────────────────────────────────
  Widget _infoCard(BuildContext context, {required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.grey[300], height: 16),
          child,
        ],
      ),
    );
  }

  // ── Date row with calendar icon ───────────────────────────────────────────
  Widget _dateRow(BuildContext context, {required String label}) {
    return Row(
      children: [
        Image.asset(
          AppAssets.history,
          width: 22,
          height: 22,
          color: context.colorScheme.primary,
          errorBuilder: (_, __, ___) => Icon(
            Icons.calendar_month,
            size: 22,
            color: context.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: context.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildAvatar(String? imageUrl, double size) {
    if (imageUrl != null && imageUrl.isNotEmpty && imageUrl.startsWith('http')) {
      return Image.network(
        imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _avatarFallback(size),
      );
    }
    return _avatarFallback(size);
  }

  Widget _avatarFallback(double size) => Container(
        width: size,
        height: size,
        color: Colors.grey[150],
        child: Icon(Icons.emoji_events, color: Colors.grey[400], size: size * 0.5),
      );
}

// ── Shared blue rounded AppBar ────────────────────────────────────────────
Widget _appBar(BuildContext context, String title) {
  final scheme = context.colorScheme;
  return Container(
    decoration: BoxDecoration(
      color: scheme.primary,
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      ),
      boxShadow: const [
        BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
      ],
    ),
    padding: EdgeInsets.only(
      top: MediaQuery.of(context).padding.top + 12,
      bottom: 16,
      left: 8,
      right: 16,
    ),
    child: Row(
      children: [
        IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.titleLarge?.copyWith(color: scheme.onPrimary),
          ),
        ),
      ],
    ),
  );
}