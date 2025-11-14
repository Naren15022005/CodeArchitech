import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

import '../state/app_state.dart';

class PersistenceService {
  final String basePath; // desktop/dev fallback (relative)
  Directory? _appDir; // resolved documents/application dir
  PersistenceService(this.basePath);

  Future<Directory> _resolveBase() async {
    if (_appDir != null) return _appDir!;
    try {
      // On mobile platforms getApplicationDocumentsDirectory gives sandbox path.
      final dir = await getApplicationDocumentsDirectory();
      _appDir = Directory('${dir.path}/alfonsito');
    } catch (_) {
      // Fallback (web or failure) to provided basePath relative dir.
      _appDir = Directory(basePath);
    }
    if (!await _appDir!.exists()) {
      await _appDir!.create(recursive: true);
    }
    return _appDir!;
  }

  Future<File> _file() async {
    final base = await _resolveBase();
    return File('${base.path}/app_state.json');
  }

  Future<void> save(AppState app) async {
    final file = await _file();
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
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(data));
  }

  Future<String> export(AppState app) async {
    // Returns JSON string (pretty) for external backup.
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
      // Reuse load-like logic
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
      final nd = decoded['nextDue'];
      if (nd is Map) {
        nd.forEach((k, v) {
          final parsed = DateTime.tryParse('$v');
          if (parsed != null) {
            // direct internal map access (not exposed) not available; scheduling will rebuild lazily on next attempts
            // For simplicity we ignore rehydrating scheduling here in prototype.
          }
        });
      }
      // Save immediately after import
      await save(app);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> reset(AppState app) async {
    app.reset();
    final file = await _file();
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<void> load(AppState app) async {
    final file = await _file();
    if (!await file.exists()) return;
    try {
      final decoded = jsonDecode(await file.readAsString());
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
      // nextDue intentionally skipped in load for prototype
    } catch (_) {
      // ignore errors for prototype
    }
  }
}
