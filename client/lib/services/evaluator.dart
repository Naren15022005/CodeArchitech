import '../models/challenge.dart';

class ChallengeEvaluator {
  int computeXp({
    required Challenge challenge,
    required double correctness,
    int streak = 0,
    List<ChallengeHint> usedHints = const [],
    int attemptNumber = 1,
    int? timeLimitSeconds,
    int? timeTakenSeconds,
    double timeBonusFactor = 0.4,
  }) {
    final base = challenge.baseXp;
    final raw = (base * correctness);
    double timeBonus = 0;
    if (timeLimitSeconds != null && timeTakenSeconds != null) {
      final remaining =
          (timeLimitSeconds - timeTakenSeconds).clamp(0, timeLimitSeconds);
      timeBonus = base * (remaining / timeLimitSeconds) * timeBonusFactor;
    }
    final streakMultiplier = 1 + (streak / 20).clamp(0, 0.5);
    final hintPenalty =
        usedHints.fold<double>(0, (acc, h) => acc + base * h.penaltyPercent);
    final retryPenalty = attemptNumber > 1 ? 5 * (attemptNumber - 1) : 0;
    final xp =
        ((raw + timeBonus) * streakMultiplier) - hintPenalty - retryPenalty;
    return xp < 0 ? 0 : xp.round();
  }
}
