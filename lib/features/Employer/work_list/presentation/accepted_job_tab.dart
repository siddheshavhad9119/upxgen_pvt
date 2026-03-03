import 'package:flutter/material.dart';
import 'package:upxgen/features/employer/work_list/presentation/work_list.dart';
import 'package:upxgen/widgets/employer/work_list.dart';

class AcceptedJobScreen extends StatelessWidget {
  const AcceptedJobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: acceptedJobsData.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final job = acceptedJobsData[index];
          return _AcceptedJobCard(job: job);
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────
class AcceptedJob {
  final String name;
  final String role;
  final String acceptedOn;

  AcceptedJob({
    required this.name,
    required this.role,
    required this.acceptedOn,
  });
}

// ─────────────────────────────────────────────
// DUMMY DATA (Remove later when using API)
// ─────────────────────────────────────────────
final List<AcceptedJob> acceptedJobsData = [
  AcceptedJob(
    name: "Rahul Sharma",
    role: "Flutter Developer",
    acceptedOn: "12 Feb 2026",
  ),
  AcceptedJob(
    name: "Anita Verma",
    role: "UI/UX Designer",
    acceptedOn: "15 Feb 2026",
  ),
  AcceptedJob(
    name: "Vikas Mehta",
    role: "Backend Developer",
    acceptedOn: "18 Feb 2026",
  ),
];

// ─────────────────────────────────────────────
// ACCEPTED JOB CARD
// ─────────────────────────────────────────────
class _AcceptedJobCard extends StatelessWidget {
  final AcceptedJob job;
  const _AcceptedJobCard({required this.job});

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
            // Navigate to job detail page (optional)
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // ── Left: Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        job.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 3),

                      // Role
                      Text(
                        job.role,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Accepted Date
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_month_outlined,
                            size: 14,
                            color: Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Accepted On ${job.acceptedOn}',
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

                // ── Right: Chevron Icon
                const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
