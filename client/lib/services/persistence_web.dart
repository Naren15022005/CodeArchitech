import 'dart:convert';
import 'dart:html' as html;

import '../state/app_state.dart';

class PersistenceService {
  // basePath is unused on web but keep the field for API compatibility with
  // the IO implementation. Initialize via an optional constructor parameter.
  final String basePath;
  PersistenceService([this.basePath = '']);

  static const _storageKey = 'alfonsito_app_state';

  Future<void> save(AppState app) async {
    final user = app.user;
    final attempts = app.attempts;
    final data = {
      'user': {
        'id': user.id,
        'name': user.name,
        'route': user.route,
        'level': user.level,
        'xp': user.xp,
        'xpToNext': user.xpToNext,
        'streak': user.streak,
        'skillMastery': user.skillMastery,
      },
      'attempts': attempts.map((k, v) => MapEntry(
          k,
          v
              .map((a) => {
                    'challengeId': a.attempt.challengeId,
                    'correctness': a.attempt.correctness,
                    'xpAwarded': a.attempt.xpAwarded,
                    'usedHints': a.attempt.usedHints,
                    'timestamp': a.attempt.timestamp.toIso8601String(),
                  })
              .toList())),
      'nextDue': app.nextDue.map((k, v) => MapEntry(k, v.toIso8601String())),
    };
    html.window.localStorage[_storageKey] =
        const JsonEncoder.withIndent('  ').convert(data);
  }

  Future<String> export(AppState app) async {
    final user = app.user;
    final attempts = app.attempts;
    final data = {
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'user': {
        'id': user.id,
        'name': user.name,
        'route': user.route,
        'level': user.level,
        'xp': user.xp,
        'xpToNext': user.xpToNext,
        'streak': user.streak,
        'skillMastery': user.skillMastery,
      },
      'attempts': attempts.map((k, v) => MapEntry(
          k,
          v
              .map((a) => {
                    'challengeId': a.attempt.challengeId,
                    'correctness': a.attempt.correctness,
                    'xpAwarded': a.attempt.xpAwarded,
                    'usedHints': a.attempt.usedHints,
                    'timestamp': a.attempt.timestamp.toIso8601String(),
                  })
              .toList())),
      'nextDue': app.nextDue.map((k, v) => MapEntry(k, v.toIso8601String())),
    };
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  Future<bool> importFromJson(AppState app, String json) async {
    try {
      final decoded = jsonDecode(json);
      if (decoded is! Map) return false;
      final user = decoded['user'];
      if (user is Map) {
        app.hydrateUser(
          id: user['id'] ?? 'imported-user',
          name: user['name'] ?? 'Player',
          route: user['route'] ?? 'js',
          level: (user['level'] as num?)?.toInt() ?? 1,
          xp: (user['xp'] as num?)?.toInt() ?? 0,
          xpToNext: (user['xpToNext'] as num?)?.toInt() ?? 100,
          streak: (user['streak'] as num?)?.toInt() ?? 0,
          skillMastery: (user['skillMastery'] is Map)
              ? (user['skillMastery'] as Map)
                  .map((k, v) => MapEntry('$k', (v as num).toInt()))
              : <String, int>{},
        );
      }
      final attempts = decoded['attempts'];
      if (attempts is Map) {
        attempts.forEach((key, list) {
          if (list is List) {
            for (final a in list) {
              if (a is Map) {
                app.hydrateAttempt(
                  challengeId: a['challengeId'],
                  correctness: (a['correctness'] as num?)?.toDouble() ?? 0,
                  xpAwarded: (a['xpAwarded'] as num?)?.toInt() ?? 0,
                  usedHints: (a['usedHints'] is List)
                      ? (a['usedHints'] as List).map((e) => '$e').toList()
                      : <String>[],
                  timestamp:
                      DateTime.tryParse(a['timestamp'] ?? '') ?? DateTime.now(),
                );
              }
            }
          }
        });
      }
      // Save to storage
      html.window.localStorage[_storageKey] =
          const JsonEncoder.withIndent('  ').convert(decoded);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> reset(AppState app) async {
    app.reset();
    html.window.localStorage.remove(_storageKey);
  }

  Future<void> load(AppState app) async {
    final raw = html.window.localStorage[_storageKey];
    if (raw == null) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return;
      final user = decoded['user'];
      if (user is Map) {
        app.hydrateUser(
          id: user['id'],
          name: user['name'],
          route: user['route'] ?? 'js',
          level: user['level'] ?? 1,
          xp: user['xp'] ?? 0,
          xpToNext: user['xpToNext'] ?? 100,
          streak: user['streak'] ?? 0,
          skillMastery: (user['skillMastery'] is Map)
              ? (user['skillMastery'] as Map)
                  .map((k, v) => MapEntry('$k', (v as num).toInt()))
              : <String, int>{},
        );
      }
      final attempts = decoded['attempts'];
      if (attempts is Map) {
        attempts.forEach((key, list) {
          if (list is List) {
            for (final a in list) {
              if (a is Map) {
                app.hydrateAttempt(
                  challengeId: a['challengeId'],
                  correctness: (a['correctness'] as num?)?.toDouble() ?? 0,
                  xpAwarded: (a['xpAwarded'] as num?)?.toInt() ?? 0,
                  usedHints: (a['usedHints'] is List)
                      ? (a['usedHints'] as List).map((e) => '$e').toList()
                      : <String>[],
                  timestamp:
                      DateTime.tryParse(a['timestamp'] ?? '') ?? DateTime.now(),
                );
              }
            }
          }
        });
      }
    } catch (_) {
      // ignore errors for prototype
    }
  }
}
