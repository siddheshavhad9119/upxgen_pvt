// lib/features/common/testimonial/presentation/screens/testimonial_list_screen.dart
//
// Matches both Kotlin images exactly:
//  • Blue rounded AppBar + back arrow + "Testimonial"
//  • Each card:
//    - Square image (left) + blue vertical divider + bold name + role below
//    - Testimonial text truncated to 3 lines with "Read More" (blue)
//    - Expanded text shows full content with "Read Less" (blue, right-aligned)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class _Testimonial {
  final String  name, role, text;
  final String? imageUrl;

  const _Testimonial({
    required this.name,
    required this.role,
    required this.text,
    this.imageUrl,
  });
}

class TestimonialListScreen extends StatelessWidget {
  const TestimonialListScreen({super.key});

  static const _items = [
    _Testimonial(
      name:     'Neeraj Bachhav',
      role:     'Early Careers and Employer Branding Lead',
      text:     "Hey there I'm Neeraj. I had theoretical knowledge but no real skills. UpXGen gave me access to practical projects where I could actually apply what I learned. It made a huge difference in how confident I feel about my abilities now",
      imageUrl: 'https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=200&q=80',
    ),
    _Testimonial(
      name:     'Mayur Gaikwad',
      role:     'Early Careers and Employer Branding Lead',
      text:     "Hello I'm Mayur. I knew I was job-ready but needed the right platform to showcase my skills. UpXGen gave me access to real opportunities and interview chances. That's how I was able to land my first job so quickly after college.",
      imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
    ),
    _Testimonial(
      name:     'Aditya Borade',
      role:     'Early Careers and Employer Branding Lead',
      text:     "Hey there, I'm Aditya. I had already built the right skills and was ready to start my career. Through UpXGen, I found the right opportunities and guidance. It helped me connect with the right people and land my dream role.",
      imageUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&q=80',
    ),
    _Testimonial(
      name:     'Aditi Govardhane',
      role:     'Early Careers and Employer Branding Lead',
      text:     "Hi I'm Aditi. I knew I was job-ready, but I just couldn't crack the right opportunity. UpXGen helped me connect with the right employers and gave me the platform to prove my skills. It truly changed my career trajectory.",
      imageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80',
    ),
    _Testimonial(
      name:     'Rahul Sharma',
      role:     'Early Careers and Employer Branding Lead',
      text:     "Hello, I'm Rahul. UpXGen provided me with real-world challenges that sharpened my technical skills. The mentorship and project exposure gave me the edge I needed to stand out in interviews and secure a great position.",
      imageUrl: 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=200&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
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
                Text('Testimonial',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── List ─────────────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
              itemCount: _items.length,
              itemBuilder: (_, i) =>
                  _TestimonialCard(item: _items[i]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// TESTIMONIAL CARD — stateful for Read More/Less
// ─────────────────────────────────────────────

class _TestimonialCard extends StatefulWidget {
  final _Testimonial item;
  const _TestimonialCard({required this.item});

  @override
  State<_TestimonialCard> createState() => _TestimonialCardState();
}

class _TestimonialCardState extends State<_TestimonialCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final t = widget.item;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 10,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header: image + blue divider + name + role ────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Square image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: t.imageUrl != null
                    ? Image.network(
                  t.imageUrl!,
                  width: 64, height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _imgFallback(),
                )
                    : _imgFallback(),
              ),

              const SizedBox(width: 10),

              // Blue vertical divider
              Container(
                width: 3,
                height: 52,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              const SizedBox(width: 10),

              // Name + role
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.name,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(t.role,
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: Colors.grey[500]),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Testimonial text ──────────────────────────────────────────
          Text(
            t.text,
            maxLines: _expanded ? null : 3,
            overflow: _expanded
                ? TextOverflow.visible
                : TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5),
          ),

          const SizedBox(height: 8),

          // ── Read More / Read Less ─────────────────────────────────────
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              child: Text(
                _expanded ? 'Read Less' : 'Read More',
                style: TextStyle(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imgFallback() => Container(
    width: 64, height: 64,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(Icons.person, color: Colors.grey[400], size: 32),
  );
}