import 'package:flutter/material.dart';
import 'package:upxgen/features/employer/work_list/presentation/work_list.dart';
import 'package:upxgen/widgets/employer/work_list.dart';

class PostedJobScreen extends StatelessWidget {
  const PostedJobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: postedJobsData.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final job = postedJobsData[index];
          return _PostedJobCard(job: job);
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────
class PostedJob {
  final String title;
  final String description;
  final String postedOn;

  PostedJob({
    required this.title,
    required this.description,
    required this.postedOn,
  });
}

// ─────────────────────────────────────────────
// DUMMY DATA (Remove when using API)
// ─────────────────────────────────────────────
final List<PostedJob> postedJobsData = [
  PostedJob(
    title: "Flutter Developer",
    description:
        "We are looking for a skilled Flutter developer to join our team.",
    postedOn: "10 Feb 2026",
  ),
  PostedJob(
    title: "UI/UX Designer",
    description:
        "Design modern, user-friendly interfaces for web and mobile apps.",
    postedOn: "14 Feb 2026",
  ),
  PostedJob(
    title: "Backend Developer",
    description: "Build scalable APIs using Node.js or FastAPI.",
    postedOn: "18 Feb 2026",
  ),
];

// ─────────────────────────────────────────────
// POSTED JOB CARD
// ─────────────────────────────────────────────
class _PostedJobCard extends StatelessWidget {
  final PostedJob job;
  const _PostedJobCard({required this.job});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Navigate to job details screen
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // ── Left: Job Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        job.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Description
                      Text(
                        job.description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),

                      // Posted Date
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_month_outlined,
                            size: 14,
                            color: Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Posted On ${job.postedOn}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                // ── Right: Chevron Icon (No error now)
                const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
