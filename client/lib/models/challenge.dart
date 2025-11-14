class ChallengeOption {
  final String value;
  final bool correct;
  ChallengeOption({required this.value, this.correct = false});
}

class ChallengeHint {
  final String id;
  final String text;
  final double penaltyPercent;
  ChallengeHint({
    required this.id,
    required this.text,
    required this.penaltyPercent,
  });
}

class ChallengeTestCase {
  final dynamic input; // Could be String / List / Map
  final dynamic output;
  final bool isError;
  ChallengeTestCase({this.input, this.output, this.isError = false});
}

enum ChallengeType { mcq, coding, project, miniProject, mixed }

class AttemptResult {
  final String challengeId;
  final bool completed;
  final double correctness; // 0..1
  final int xpAwarded;
  final List<String> usedHints;
  final DateTime timestamp;
  final Map<String, dynamic>? meta;
  AttemptResult({
    required this.challengeId,
    required this.completed,
    required this.correctness,
    required this.xpAwarded,
    required this.usedHints,
    this.meta,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class Challenge {
  final String id;
  final String title;
  final ChallengeType type;
  final int difficulty; // 1..10
  final int baseXp;
  final List<String> tags;
  final String statement;
  final List<ChallengeOption> options;
  final List<ChallengeTestCase> tests;
  final List<ChallengeHint> hints;
  final Map<String, dynamic>? extra; // Any additional raw fields

  Challenge({
    required this.id,
    required this.title,
    required this.type,
    required this.difficulty,
    required this.baseXp,
    required this.tags,
    required this.statement,
    this.options = const [],
    this.tests = const [],
    this.hints = const [],
    this.extra,
  });

  static ChallengeType _parseType(String raw) {
    switch (raw.toLowerCase()) {
      case 'mcq':
        return ChallengeType.mcq;
      case 'coding':
        return ChallengeType.coding;
      case 'project':
        return ChallengeType.project;
      case 'mini-project':
      case 'mini_project':
        return ChallengeType.miniProject;
      case 'mcq+coding':
      case 'mixed':
        return ChallengeType.mixed;
      default:
        return ChallengeType.mcq;
    }
  }

  factory Challenge.fromMap(Map data) {
    List<String> tags =
        (data['tags'] as List?)?.map((e) => '$e').toList() ?? [];
    List<ChallengeOption> options = [];
    if (data['options'] is List) {
      options = (data['options'] as List)
          .map((o) => ChallengeOption(
              value: '${o['value']}', correct: o['correct'] == true))
          .toList();
    } else if (data['mcq_options'] is List) {
      options = (data['mcq_options'] as List)
          .map((o) => ChallengeOption(
              value: '${o['value']}', correct: o['correct'] == true))
          .toList();
    }
    List<ChallengeTestCase> tests = [];
    if (data['tests'] is List) {
      tests = (data['tests'] as List)
          .map((t) => ChallengeTestCase(
              input: t['input'],
              output: t['output'],
              isError: t['error'] == true))
          .toList();
    } else if (data['coding_tests'] is List) {
      tests = (data['coding_tests'] as List)
          .map((t) => ChallengeTestCase(
              input: t['input'],
              output: t['output'],
              isError: t['error'] == true))
          .toList();
    }
    List<ChallengeHint> hints = [];
    if (data['hints'] is List) {
      hints = (data['hints'] as List)
          .map((h) => ChallengeHint(
                id: '${h['id'] ?? ''}',
                text: '${h['text'] ?? ''}',
                penaltyPercent: (h['penalty_percent'] is num)
                    ? (h['penalty_percent'] as num).toDouble()
                    : 0.0,
              ))
          .toList();
    }
    return Challenge(
      id: '${data['id']}',
      title: '${data['title'] ?? data['name'] ?? ''}',
      type: _parseType('${data['type'] ?? 'mcq'}'),
      difficulty:
          (data['difficulty'] is num) ? (data['difficulty'] as num).toInt() : 1,
      baseXp: (data['baseXp'] is num) ? (data['baseXp'] as num).toInt() : 0,
      tags: tags,
      statement: '${data['statement'] ?? data['statement_coding'] ?? ''}',
      options: options,
      tests: tests,
      hints: hints,
      extra: Map<String, dynamic>.from(data),
    );
  }
}
