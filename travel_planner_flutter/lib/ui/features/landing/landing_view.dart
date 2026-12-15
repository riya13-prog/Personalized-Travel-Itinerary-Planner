// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

/// Public marketing landing page matching the SaaS editorial design from the brief.
class LandingView extends StatelessWidget {
  const LandingView({super.key, required this.repository});

  final TravelRepository repository;

  @override
  Widget build(BuildContext context) {
    final isSignedIn = repository.isAuthenticated;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface.withOpacity(0.95),
            surfaceTintColor: Colors.transparent,
            toolbarHeight: 70,
            title: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Row(
                  children: [
                    const BrandMark(),
                    const Spacer(),
                    if (MediaQuery.sizeOf(context).width > 720) ...[
                      TextButton(
                        onPressed: () => context.go('/explore'),
                        child: const Text('Explore Vibes'),
                      ),
                      const SizedBox(width: 8),
                    ],
                    if (isSignedIn)
                      ElevatedButton(
                        onPressed: () => context.go('/app/overview'),
                        child: const Text('Open Workspace'),
                      )
                    else ...[
                      TextButton(
                        onPressed: () => context.go('/auth'),
                        child: const Text('Sign In'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () => context.go('/auth'),
                        child: const Text('Get Started'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Divider(height: 1),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 48,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _HeroSection(
                        onPrimaryTap: () => context.go(
                          isSignedIn ? '/app/create' : '/auth',
                        ),
                        onExploreTap: () => context.go(
                          isSignedIn ? '/app/explore' : '/explore',
                        ),
                      ),
                      const SizedBox(height: 72),
                      _FeaturesSection(),
                      const SizedBox(height: 64),
                      _ReliabilitySection(),
                      const SizedBox(height: 56),
                      _TestimonialsSection(),
                      const SizedBox(height: 64),
                      _BottomCtaBanner(
                        onTap: () => context.go(
                          isSignedIn ? '/app/create' : '/auth',
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.onPrimaryTap,
    required this.onExploreTap,
  });

  final VoidCallback onPrimaryTap;
  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 880;
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            'POWERED BY SERVERPOD + GENERATIVE AI',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text.rich(
          TextSpan(
            text: 'Plan your next\n',
            children: [
              TextSpan(
                text: 'adventure in seconds.',
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
          style: Theme.of(context).textTheme.displayLarge,
        ),
        const SizedBox(height: 18),
        Text(
          'Your AI-powered travel companion that replaces hours of fragmented research with route-optimized, budget-conscious, day-by-day itineraries tailored to your vibe.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: onPrimaryTap,
              icon: const Icon(Icons.auto_awesome_rounded, size: 18),
              label: const Text('Start Planning Free'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onExploreTap,
              icon: const Icon(Icons.explore_outlined, size: 18),
              label: const Text('Explore Vibes'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 16,
                ),
              ),
            ),
          ],
        ),
      ],
    );

    final previewCard = _HeroPreviewCard();

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(flex: 6, child: copy),
          const SizedBox(width: 48),
          Expanded(flex: 5, child: previewCard),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        copy,
        const SizedBox(height: 36),
        previewCard,
      ],
    );
  }
}

class _HeroPreviewCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.obsidian.withOpacity(0.06),
            blurRadius: 32,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.obsidian,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'DAY 01 · HYDERABAD',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Cap ₹2,500',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.emerald,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _previewSlot(
            'MORNING EXPLORATION',
            'Charminar & Laad Bazaar',
            '120 min · ₹200',
            const Color(0xFF0284C7),
          ),
          const SizedBox(height: 10),
          _previewSlot(
            'AFTERNOON JOURNEY',
            'Salar Jung Museum Loop',
            '180 min · ₹350',
            const Color(0xFFD97706),
          ),
          const SizedBox(height: 10),
          _previewSlot(
            'CUISINE & DINING',
            'Old City Culinary Trail',
            '75 min · ₹650',
            const Color(0xFFE11D48),
          ),
        ],
      ),
    );
  }

  Widget _previewSlot(String slot, String title, String meta, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.canvas,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slot,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                    color: color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            meta,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 11,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const items = [
      (
        icon: Icons.auto_awesome_outlined,
        title: 'AI-Powered Planning',
        desc:
            'Personalized itineraries generated from your travel style, interests, dietary restrictions, and mobility needs.',
      ),
      (
        icon: Icons.route_outlined,
        title: 'Smart Route Optimization',
        desc:
            'Clusters nearby neighborhoods chronologically to minimize transit time and eliminate backtracking.',
      ),
      (
        icon: Icons.account_balance_wallet_outlined,
        title: 'Budget-Conscious',
        desc:
            'Daily INR budget caps with realistic per-activity cost estimates tailored to solo, couple, or group trips.',
      ),
      (
        icon: Icons.schedule_outlined,
        title: 'Time Management',
        desc:
            'Pacing modes (Relaxed, Moderate, Fast) plus single-day regeneration and instant Markdown sharing.',
      ),
    ];

    return Column(
      children: [
        Text(
          'Built for the modern traveler',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 10),
        Text(
          'Everything you need to organize your journey, all in one unified workspace.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 32),
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth > 900
                ? 4
                : (constraints.maxWidth > 540 ? 2 : 1);
            final width = (constraints.maxWidth - (cols - 1) * 16) / cols;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: items
                  .map(
                    (item) => SizedBox(
                      width: width,
                      child: Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item.icon,
                                color: AppColors.primary,
                                size: 22,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              item.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.desc,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class _ReliabilitySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 16,
        spacing: 24,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enterprise-grade reliability',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'Backed by Serverpod Cloud, PostgreSQL persistence, and modular LLM orchestration.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          Wrap(
            spacing: 20,
            children: ['GROQ AI', 'SERVERPOD CLOUD', 'POSTGRESQL', 'FLUTTER']
                .map(
                  (badge) => Text(
                    badge,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                      color: AppColors.textMuted,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _TestimonialsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const quotes = [
      (
        quote:
            '"Finally, a travel tool that respects my daily budget and dietary needs. The AI itinerary saved me hours."',
        author: 'Sarah Jenkins',
        role: 'DIGITAL NOMAD',
      ),
      (
        quote:
            '"The route optimization is real. We covered more neighborhoods in 3 days without rushing."',
        author: 'Michael Chen',
        role: 'FREQUENT FLYER',
      ),
      (
        quote:
            '"Clean, fast, and effortless. Regenerating a single day when plans changed worked like magic."',
        author: 'Elena Rodriguez',
        role: 'ADVENTURE BLOGGER',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth > 860 ? 3 : 1;
        final width = (constraints.maxWidth - (cols - 1) * 16) / cols;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: quotes
              .map(
                (q) => SizedBox(
                  width: width,
                  child: Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: List.generate(
                            5,
                            (_) => const Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: Color(0xFFF59E0B),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          q.quote,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          q.author,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          q.role,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.7,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _BottomCtaBanner extends StatelessWidget {
  const _BottomCtaBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.obsidian, AppColors.obsidianSoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Text(
            'Your next story\nstarts here.',
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Plan tailored trips with real-time AI generation, saved places, and shareable day plans.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            ),
            child: const Text('Create My Itinerary'),
          ),
        ],
      ),
    );
  }
}
