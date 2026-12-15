import 'package:travel_planner_server/src/generated/protocol.dart';

/// Formats a [TripWithItinerary] into a portable Markdown travel document.
class ItineraryExportService {
  static String toMarkdown(TripWithItinerary data) {
    final trip = data.trip;
    final itinerary = data.itinerary;
    final buf = StringBuffer();

    buf.writeln('# ${trip.destination} — Personalized Travel Itinerary');
    buf.writeln();
    buf.writeln(
      '- **Dates:** ${_fmtDate(trip.startDate)} to ${_fmtDate(trip.endDate)} (${trip.durationDays} days)',
    );
    buf.writeln('- **Travel Style:** ${trip.travelStyle} (${trip.pace} pace)');
    buf.writeln('- **Group Size:** ${trip.groupSize} traveler(s)');
    buf.writeln(
      '- **Daily Budget Cap:** ₹${trip.budgetPerDayInr.round()} INR | **Total Estimated:** ₹${trip.totalEstimatedCost.round()} INR',
    );
    if (trip.interests.isNotEmpty) {
      buf.writeln('- **Interests:** ${trip.interests.join(', ')}');
    }
    if (trip.dietaryRestrictions.isNotEmpty) {
      buf.writeln('- **Dietary:** ${trip.dietaryRestrictions.join(', ')}');
    }
    if (trip.mobilityConcerns != null &&
        trip.mobilityConcerns!.trim().isNotEmpty) {
      buf.writeln('- **Mobility Notes:** ${trip.mobilityConcerns}');
    }
    buf.writeln();

    if (itinerary == null) {
      buf.writeln('_No itinerary generated yet._');
      return buf.toString();
    }

    buf.writeln('## Summary');
    buf.writeln(itinerary.summary);
    buf.writeln();

    for (final day in itinerary.days) {
      buf.writeln('## Day ${day.dayNumber}: ${day.title} (${day.dateLabel})');
      buf.writeln(
        '_Estimated spend: ₹${day.estimatedCostInr.round()} / Daily cap: ₹${day.dailyCapInr.round()}_',
      );
      buf.writeln();

      for (final act in day.activities) {
        buf.writeln(
          '- **[${act.slot.toUpperCase()}] ${act.title}** (${act.locationName}, ${act.durationMinutes} min, ${act.costDisplay})',
        );
        buf.writeln('  ${act.description}');
      }
      if (day.notes != null && day.notes!.trim().isNotEmpty) {
        buf.writeln();
        buf.writeln('> **Tip:** ${day.notes}');
      }
      buf.writeln();
    }

    return buf.toString();
  }

  static String _fmtDate(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
