import 'package:flutter/material.dart';
import 'package:upxgen/features/Employer/work_list/presentation/work_list.dart';
import 'package:upxgen/widgets/employer/work_list.dart';

class RequestedJobScreen extends StatelessWidget {
  const RequestedJobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: requestedJobsData.length,
        itemBuilder: (context, groupIndex) {
          final group = requestedJobsData[groupIndex];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Job Title
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E293B),
                  ),
                  children: [
                    const TextSpan(text: 'Job Title : '),
                    TextSpan(
                      text: group.jobTitle,
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // ── Applicants
              ...group.applicants.map(
                (applicant) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ApplicantCard(applicant: applicant),
                ),
              ),
              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MODELS
// ─────────────────────────────────────────────

class RequestedJobGroup {
  final String jobTitle;
  final List<Applicant> applicants;

  RequestedJobGroup({required this.jobTitle, required this.applicants});
}

class Applicant {
  final String name;
  final String degree;
  final String location;
  final String date;
  final String status; // applied / accepted / rejected

  Applicant({
    required this.name,
    required this.degree,
    required this.location,
    required this.date,
    required this.status,
  });
}

// ─────────────────────────────────────────────
// DUMMY DATA
// ─────────────────────────────────────────────

final List<RequestedJobGroup> requestedJobsData = [
  RequestedJobGroup(
    jobTitle: "Flutter Developer",
    applicants: [
      Applicant(
        name: "Rahul Sharma",
        degree: "B.Tech Computer Engineering",
        location: "Mumbai",
        date: "12 Feb 2026",
        status: "applied",
      ),
      Applicant(
        name: "Anita Verma",
        degree: "BCA",
        location: "Pune",
        date: "10 Feb 2026",
        status: "accepted",
      ),
      Applicant(
        name: "Vikas Mehta",
        degree: "MCA",
        location: "Delhi",
        date: "09 Feb 2026",
        status: "rejected",
      ),
    ],
  ),
];

// ─────────────────────────────────────────────
// APPLICANT CARD
// ─────────────────────────────────────────────

class _ApplicantCard extends StatelessWidget {
  final Applicant applicant;
  const _ApplicantCard({required this.applicant});

  Color get _avatarColor {
    final colors = [
      const Color(0xFF4F46E5),
      const Color(0xFF0891B2),
      const Color(0xFF059669),
      const Color(0xFFD97706),
      const Color(0xFFDC2626),
    ];
    return colors[applicant.name.codeUnitAt(0) % colors.length];
  }

  String get _initials {
    final parts = applicant.name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}';
    return parts[0][0];
  }

  @override
  Widget build(BuildContext context) {
    final bool isDateGreen = applicant.status != 'applied';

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
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [_avatarColor.withOpacity(0.8), _avatarColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                _initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    applicant.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    applicant.degree,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(height: 6),

                  _MetaRow(
                    icon: Icons.location_on_outlined,
                    text: applicant.location,
                    color: const Color(0xFF64748B),
                  ),
                  const SizedBox(height: 3),

                  _MetaRow(
                    icon: Icons.calendar_month_outlined,
                    text: applicant.date,
                    color: isDateGreen
                        ? const Color(0xFF16A34A)
                        : const Color(0xFF64748B),
                  ),

                  if (applicant.status != 'applied') ...[
                    const SizedBox(height: 4),
                    _StatusBadge(status: applicant.status),
                  ],
                ],
              ),
            ),

            const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// META ROW
// ─────────────────────────────────────────────

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _MetaRow({required this.icon, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 5),
        Text(text, style: TextStyle(fontSize: 12, color: color)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// STATUS BADGE
// ─────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final isAccepted = status == 'accepted';
    final color = isAccepted
        ? const Color(0xFF16A34A)
        : const Color(0xFFDC2626);
    final label = isAccepted ? 'Accepted' : 'Rejected';

    return Row(
      children: [
        Icon(Icons.assignment_outlined, size: 14, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
