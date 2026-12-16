import 'dart:collection';

import 'package:serverpod/serverpod.dart';

/// Applies strict HTTP security headers to all web server responses.
Handler securityHeadersMiddleware(Handler next) {
  return (Request req) async {
    final result = await next(req);
    if (result is! Response) return result;

    return result.copyWith(
      headers: result.headers.transform((mh) {
        mh['Strict-Transport-Security'] = [
          'max-age=31536000; includeSubDomains',
        ];
        mh['X-Frame-Options'] = ['DENY'];
        mh['X-Content-Type-Options'] = ['nosniff'];
        mh['Referrer-Policy'] = ['strict-origin-when-cross-origin'];
        mh['Permissions-Policy'] = [
          'geolocation=(), microphone=(), camera=()',
        ];
        mh['Content-Security-Policy'] = [
          "default-src 'self'; "
              "script-src 'self' 'unsafe-inline' 'wasm-unsafe-eval' https://www.gstatic.com https://accounts.google.com blob:; "
              "worker-src 'self' blob:; "
              "style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; "
              "font-src 'self' data: https://fonts.gstatic.com; "
              "img-src 'self' data: blob: https://images.unsplash.com; "
              "connect-src 'self' https: wss:; "
              "frame-ancestors 'none'; base-uri 'self';",
        ];
      }),
    );
  };
}

/// Sliding-window IP rate limiter for the web server (default 300 req/min).
Handler webRateLimitMiddleware(
  Handler next, {
  int maxRequestsPerMinute = 300,
}) {
  final buckets = HashMap<String, List<DateTime>>();

  return (Request req) async {
    final forwardedFor = req.headers['x-forwarded-for']?.firstOrNull;
    final hostHeader = req.headers['host']?.firstOrNull;
    final clientIp =
        forwardedFor?.split(',').first.trim() ?? hostHeader ?? 'unknown';

    final now = DateTime.now().toUtc();
    final cutoff = now.subtract(const Duration(minutes: 1));

    final timestamps = buckets.putIfAbsent(clientIp, () => <DateTime>[]);
    timestamps.removeWhere((t) => t.isBefore(cutoff));

    if (timestamps.length >= maxRequestsPerMinute) {
      return Response(
        429,
        body: Body.fromString('Too many requests. Please try again later.'),
      );
    }

    timestamps.add(now);

    if (buckets.length > 5000) {
      buckets.removeWhere(
        (_, list) => list.isEmpty || list.last.isBefore(cutoff),
      );
    }

    return await next(req);
  };
}
