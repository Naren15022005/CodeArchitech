import 'dart:collection';

import '../models/challenge.dart';
import '../models/user.dart';
import '../services/evaluator.dart';

class AttemptRecord {
  final AttemptResult attempt;
  AttemptRecord(this.attempt);
}

class AppState {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  final ChallengeEvaluator _evaluator = ChallengeEvaluator();

  UserProfile _user = UserProfile(
    id: 'local-user',
    name: 'Player',
    route: 'js',
    level: 1,
    xp: 0,
    xpToNext: 100,
    streak: 0,
    skillMastery: {},
  );

  UserProfile get user => _user;

  final Map<String, List<AttemptRecord>> _attempts = {};
  UnmodifiableMapView<String, List<AttemptRecord>> get attempts =>
      UnmodifiableMapView(_attempts);
  // Spaced repetition scheduling: next due timestamp per challenge
  final Map<String, DateTime> _nextDue = {};
  UnmodifiableMapView<String, DateTime> get nextDue =>
      UnmodifiableMapView(_nextDue);

  AttemptResult registerAttempt({
    required Challenge challenge,
    required double correctness,
    List<ChallengeHint> usedHints = const [],
    int timeLimitSeconds = 0,
    int timeTakenSeconds = 0,
    Map<String, dynamic>? meta,
  }) {
    final streak = _user.streak; // simplistic; we won't reset yet
    final attemptNumber = (_attempts[challenge.id]?.length ?? 0) + 1;
    final xp = _evaluator.computeXp(
      challenge: challenge,
      correctness: correctness,
      streak: streak,
      usedHints: usedHints,
      attemptNumber: attemptNumber,
      timeLimitSeconds: timeLimitSeconds == 0 ? null : timeLimitSeconds,
      timeTakenSeconds: timeLimitSeconds == 0 ? null : timeTakenSeconds,
    );
    final result = AttemptResult(
      challengeId: challenge.id,
      completed: correctness >= 1,
      correctness: correctness,
      xpAwarded: xp,
      usedHints: usedHints.map((h) => h.id).toList(),
      meta: meta,
    );
    _attempts.putIfAbsent(challenge.id, () => []).add(AttemptRecord(result));
    _applyXp(xp, success: correctness == 1);
    _updateMastery(challenge, correctness);
    _scheduleNext(challenge.id, correctness);
    return result;
  }

  void _applyXp(int xp, {required bool success}) {
    int newXp = _user.xp + xp;
    int level = _user.level;
    int xpToNext = _user.xpToNext;
    bool leveled = false;
    while (newXp >= xpToNext) {
      newXp -= xpToNext;
      level += 1;
      xpToNext = 100 + (level - 1) * 50; // simple progression
      leveled = true;
    }
    final streak = success ? _user.streak + 1 : 0; // reset on failure
    _user = UserProfile(
      id: _user.id,
      name: _user.name,
      route: _user.route,
      level: level,
      xp: newXp,
      xpToNext: xpToNext,
      streak: streak,
      skillMastery: _user.skillMastery,
    );
    if (leveled) {
      // placeholder: could add perk points, etc.
    }
  }

  // Simple exponential moving average for each tag as a proxy for skills.
  void _updateMastery(Challenge challenge, double correctness) {
    const alpha = 0.35; // tuning parameter
    final updated = Map<String, int>.from(_user.skillMastery);
    for (final tag in challenge.tags) {
      final old = updated[tag]?.toDouble() ?? 50.0; // neutral baseline
      final newVal = alpha * (correctness * 100) + (1 - alpha) * old;
      updated[tag] = newVal.round();
    }
    _user = UserProfile(
      id: _user.id,
      name: _user.name,
      route: _user.route,
      level: _user.level,
      xp: _user.xp,
      xpToNext: _user.xpToNext,
      streak: _user.streak,
      skillMastery: updated,
    );
  }

  // Naive recommendation: find the lowest mastery tag and return first challenge id matching it
  String? recommendNext(List<Challenge> all) {
    if (all.isEmpty) return null;
    final now = DateTime.now();
    // Partition challenges into due (or never attempted) and not-yet-due
    final due = <Challenge>[];
    final later = <Challenge>[];
    for (final ch in all) {
      final dueAt = _nextDue[ch.id];
      if (dueAt == null || dueAt.isBefore(now) || dueAt.isAtSameMomentAs(now)) {
        due.add(ch);
      } else {
        later.add(ch);
      }
    }
    final pool = due.isNotEmpty ? due : all; // fallback to all if nothing due
    // Build average mastery per tag from user, default mid value.
    final mastery = _user.skillMastery;
    // Pick weakest tag among those present in available challenges.
    String? weakestTag;
    double weakestValue = double.infinity;
    final tagSet = <String>{};
    for (final ch in all) {
      for (final t in ch.tags) {
        tagSet.add(t);
      }
    }
    for (final t in tagSet) {
      final val = mastery[t]?.toDouble() ?? 50.0;
      if (val < weakestValue) {
        weakestValue = val;
        weakestTag = t;
      }
    }
    if (weakestTag == null) return all.first.id;
    // Filter challenges by weakest tag and choose the one with difficulty near target.
    final targetDifficulty = _estimateTargetDifficulty();
    Challenge? best;
    int bestDiff = 999;
    for (final ch in pool.where((c) => c.tags.contains(weakestTag))) {
      final diff = (ch.difficulty - targetDifficulty).abs();
      if (diff < bestDiff) {
        best = ch;
        bestDiff = diff;
      }
    }
    return (best ?? pool.first).id;
  }

  int _estimateTargetDifficulty() {
    // Very simple rule based on level: every 3 levels increase difficulty.
    return 1 + ((_user.level - 1) / 3).floor();
  }

  // Hydration (loading from persisted storage)
  void hydrateUser({
    required String id,
    required String name,
    required String route,
    required int level,
    required int xp,
    required int xpToNext,
    required int streak,
    required Map<String, int> skillMastery,
  }) {
    _user = UserProfile(
      id: id,
      name: name,
      route: route,
      level: level,
      xp: xp,
      xpToNext: xpToNext,
      streak: streak,
      skillMastery: skillMastery,
    );
  }

  void hydrateAttempt({
    required String challengeId,
    required double correctness,
    required int xpAwarded,
    required List<String> usedHints,
    required DateTime timestamp,
    Map<String, dynamic>? meta,
  }) {
    final attempt = AttemptResult(
      challengeId: challengeId,
      completed: correctness >= 1,
      correctness: correctness,
      xpAwarded: xpAwarded,
      usedHints: usedHints,
      timestamp: timestamp,
      meta: meta,
    );
    _attempts.putIfAbsent(challengeId, () => []).add(AttemptRecord(attempt));
  }

  // Reset everything (attempts, schedule, user stats)
  void reset() {
    _attempts.clear();
    _nextDue.clear();
    _user = UserProfile(
      id: 'local-user',
      name: 'Player',
      route: 'js',
      level: 1,
      xp: 0,
      xpToNext: 100,
      streak: 0,
      skillMastery: {},
    );
  }

  // Reset only achievements-related state: attempts, scheduling, streak, mastery.
  // Keeps current level and XP as-is.
  void resetAchievements() {
    _attempts.clear();
    _nextDue.clear();
    _user = UserProfile(
      id: _user.id,
      name: _user.name,
      route: _user.route,
      level: _user.level,
      xp: _user.xp,
      xpToNext: _user.xpToNext,
      streak: 0,
      skillMastery: {},
    );
  }

  // Reset attempts and scheduling entries for challenge IDs starting with prefix
  // e.g., prefix 'world0:' will clear Mundo 0 progress (modules/boss),
  // without touching user level/xp.
  void resetByPrefix(String prefix) {
    final keys = _attempts.keys.where((k) => k.startsWith(prefix)).toList();
    for (final k in keys) {
      _attempts.remove(k);
    }
    final dueKeys = _nextDue.keys.where((k) => k.startsWith(prefix)).toList();
    for (final k in dueKeys) {
      _nextDue.remove(k);
    }
  }

  void _scheduleNext(String challengeId, double correctness) {
    // Very simple Leitner-like expansion: incorrect => quick retry, correct => increasing interval
    final now = DateTime.now();
    final attempts = _attempts[challengeId] ?? [];
    final successes = attempts.where((a) => a.attempt.correctness >= 1).length;
    Duration interval;
    if (correctness < 1) {
      interval = const Duration(minutes: 10); // quick revisit
    } else {
      switch (successes) {
        case 0:
        case 1:
          interval = const Duration(hours: 6);
          break;
        case 2:
          interval = const Duration(days: 1);
          break;
        case 3:
          interval = const Duration(days: 3);
          break;
        case 4:
          interval = const Duration(days: 7);
          break;
        default:
          interval = Duration(days: 14 + (successes - 5) * 7);
      }
    }
    _nextDue[challengeId] = now.add(interval);
  }
}
