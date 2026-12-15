import 'package:serverpod/serverpod.dart';
import 'package:travel_planner_server/src/generated/protocol.dart';

/// Cache-backed rate limiter to prevent abuse and AI quota exhaustion.
class EndpointRateLimiter {
  /// Increments the counter for [key] within [window] and throws
  /// [TravelPlannerException] when [maxRequests] is exceeded.
  static Future<void> check(
    Session session, {
    required String key,
    required int maxRequests,
    required Duration window,
  }) async {
    final cacheKey = 'rl:$key';
    final cached = await session.caches.local.get<RateLimitCounter>(cacheKey);
    final currentCount = cached?.count ?? 0;

    if (currentCount >= maxRequests) {
      session.log(
        'Rate limit exceeded for key=$key ($currentCount/$maxRequests)',
        level: LogLevel.warning,
      );
      throw TravelPlannerException(
        message: 'Too many requests. Please wait a moment and try again.',
        code: 'rate_limited',
      );
    }

    await session.caches.local.put(
      cacheKey,
      RateLimitCounter(count: currentCount + 1),
      lifetime: window,
    );
  }
}
