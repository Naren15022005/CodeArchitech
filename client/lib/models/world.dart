class WorldIndexEntry {
  final String id;
  final bool required;
  WorldIndexEntry({required this.id, this.required = true});
}

class WorldDescriptor {
  final String id;
  final String title;
  final String description;
  final String route; // core / js / php
  final int version;
  final List<WorldIndexEntry> challenges;
  final String? bossId;
  final List<String> nextWorlds;
  WorldDescriptor({
    required this.id,
    required this.title,
    required this.description,
    required this.route,
    required this.version,
    required this.challenges,
    this.bossId,
    this.nextWorlds = const [],
  });
}
