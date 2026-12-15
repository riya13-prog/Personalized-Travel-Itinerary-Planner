// ignore_for_file: deprecated_member_use
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../theme/app_theme.dart';

/// Maps backend and transport exceptions to safe user-facing messages.
String friendlyError(Object error) {
  if (error is TravelPlannerException) {
    return error.message;
  }
  if (kDebugMode) {
    return '$error';
  }
  return 'Something went wrong. Please try again.';
}

/// Formats an INR amount concisely (e.g. `₹3,500`).
String formatInr(double amount) {
  final fmt = NumberFormat.decimalPattern('en_IN');
  return '₹${fmt.format(amount.round())}';
}

/// Formats a DateTime as `yyyy-MM-dd` or `dd MMM yyyy`.
String formatShortDate(DateTime dt) {
  return DateFormat('dd MMM yyyy').format(dt.toLocal());
}

/// Brand logo mark used in top bars and sidebar.
class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.dark = false,
    this.compact = false,
  });

  final bool dark;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, Color(0xFF0284C7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.explore_rounded,
            color: Colors.white,
            size: 19,
          ),
        ),
        if (!compact) ...[
          const SizedBox(width: 10),
          Text(
            'TravelPlanner',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
              color: dark ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ],
      ],
    );
  }
}

/// Network image with graceful gradient/icon placeholder so tests and offline states never break.
class DestinationCoverImage extends StatelessWidget {
  const DestinationCoverImage({
    super.key,
    required this.imageUrl,
    this.height = 180,
    this.borderRadius = 12,
    this.label,
  });

  final String? imageUrl;
  final double height;
  final double borderRadius;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim();
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: url != null && url.isNotEmpty
            ? Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _fallback(),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return _fallback();
                },
              )
            : _fallback(),
      ),
    );
  }

  Widget _fallback() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF0284C7), Color(0xFF0D9488)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.landscape_rounded,
              color: Colors.white70,
              size: 32,
            ),
            if (label != null) ...[
              const SizedBox(height: 6),
              Text(
                label!,
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// KPI stat card used on Workspace Overview.
class KpiStatCard extends StatelessWidget {
  const KpiStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.accentColor = AppColors.primary,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: accentColor, size: 21),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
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

/// Slot badge metadata for day-wise itinerary cards.
({String label, IconData icon, Color color}) slotMeta(String slot) {
  return switch (slot.toLowerCase()) {
    'morning' => (
      label: 'MORNING EXPLORATION',
      icon: Icons.wb_sunny_outlined,
      color: const Color(0xFF0284C7),
    ),
    'afternoon' => (
      label: 'AFTERNOON JOURNEY',
      icon: Icons.explore_outlined,
      color: const Color(0xFFD97706),
    ),
    'evening' => (
      label: 'EVENING CHARM',
      icon: Icons.nights_stay_outlined,
      color: const Color(0xFF4F46E5),
    ),
    'dining' => (
      label: 'CUISINE & DINING',
      icon: Icons.restaurant_outlined,
      color: const Color(0xFFE11D48),
    ),
    'transit' => (
      label: 'TRANSIT',
      icon: Icons.directions_transit_outlined,
      color: const Color(0xFF0D9488),
    ),
    _ => (
      label: slot.toUpperCase(),
      icon: Icons.place_outlined,
      color: AppColors.primary,
    ),
  };
}
