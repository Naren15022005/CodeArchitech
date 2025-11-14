class UserProfile {
  final String id;
  final String name;
  final String route; // js | php | mixed
  final int level;
  final int xp;
  final int xpToNext;
  final int streak;
  final Map<String, int> skillMastery; // skill -> 0..100

  UserProfile({
    required this.id,
    required this.name,
    required this.route,
    required this.level,
    required this.xp,
    required this.xpToNext,
    required this.streak,
    required this.skillMastery,
  });
}
