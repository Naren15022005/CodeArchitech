import 'dart:io';
import 'package:yaml/yaml.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../models/challenge.dart';

// World parsing will be simple map extraction; create minimal struct locally to avoid unused warnings.
class LoadedWorldRef {
  final String id;
  final List<String> challengeIds;
  LoadedWorldRef(this.id, this.challengeIds);
}

// NOTE: This simple loader assumes running in a Flutter environment with
// access to local assets. For now it loads from file system (dev prototype).
// In production these would be baked as assets or fetched via API.

class ContentLoader {
  final String? rootPath; // optional filesystem path for dev
  ContentLoader([this.rootPath]);

  Future<List<String>> listChallengeFiles() async {
    if (rootPath != null) {
      final dir = Directory('${rootPath!}/challenges');
      if (!await dir.exists()) return [];
      return dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.yml') || f.path.endsWith('.yaml'))
          .map((f) => f.path)
          .toList();
    } else {
      final manifest = await _loadManifest();
      return manifest['challenges']?.cast<String>() ?? const [];
    }
  }

  Future<Challenge?> loadChallengeFile(String path) async {
    try {
      String raw;
      if (rootPath != null && File(path).existsSync()) {
        raw = await File(path).readAsString();
      } else {
        // asset path expects only filename
        final assetPath =
            'assets/content/challenges/${path.split(Platform.pathSeparator).last}';
        raw = await rootBundle.loadString(assetPath);
      }
      final doc = loadYaml(raw);
      if (doc is YamlMap) {
        final map = Map<String, dynamic>.from(doc);
        return Challenge.fromMap(map);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<List<Challenge>> loadAllChallenges() async {
    final files = await listChallengeFiles();
    final result = <Challenge>[];
    for (final f in files) {
      final ch = await loadChallengeFile(f);
      if (ch != null) result.add(ch);
    }
    return result;
  }

  Future<List<LoadedWorldRef>> loadWorlds() async {
    final refs = <LoadedWorldRef>[];
    if (rootPath != null) {
      final dir = Directory('${rootPath!}/worlds');
      if (!await dir.exists()) return [];
      for (final f in dir.listSync().whereType<File>()) {
        if (!(f.path.endsWith('.yml') || f.path.endsWith('.yaml'))) continue;
        try {
          final doc = loadYaml(await f.readAsString());
          _parseWorldDoc(doc, refs);
        } catch (_) {}
      }
    } else {
      final manifest = await _loadManifest();
      final worlds = manifest['worlds']?.cast<String>() ?? const [];
      for (final asset in worlds) {
        try {
          final raw =
              await rootBundle.loadString('assets/content/worlds/$asset');
          final doc = loadYaml(raw);
          _parseWorldDoc(doc, refs);
        } catch (_) {}
      }
    }
    return refs;
  }

  void _parseWorldDoc(dynamic doc, List<LoadedWorldRef> refs) {
    if (doc is YamlMap) {
      final map = Map<String, dynamic>.from(doc);
      final id = map['id']?.toString() ?? 'unknown';
      final challenges = <String>[];
      if (map['challenges'] is List) {
        for (final c in (map['challenges'] as List)) {
          if (c is Map && c['id'] != null) challenges.add(c['id'].toString());
        }
      }
      refs.add(LoadedWorldRef(id, challenges));
    }
  }
}

Future<Map<String, dynamic>> _manifestCache = Future.value({});

Future<Map<String, dynamic>> _loadManifest() async {
  // simple in-memory cache
  final current = await _manifestCache;
  if (current.isNotEmpty) return current;
  try {
    final raw = await rootBundle.loadString('assets/content/manifest.yaml');
    final doc = loadYaml(raw);
    if (doc is YamlMap) {
      final map = Map<String, dynamic>.from(doc);
      _manifestCache = Future.value(map);
      return map;
    }
  } catch (_) {}
  return {};
}
