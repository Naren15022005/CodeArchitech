class GoalResult {
  final String goalId;
  final double progress;
  final bool completed;

  GoalResult({
    required this.goalId,
    required this.progress,
    required this.completed,
  });

  factory GoalResult.fromJson(Map<String, dynamic> json) {
    return GoalResult(
      goalId: json['goalId'] as String,
      progress: (json['progress'] as num).toDouble(),
      completed: json['completed'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
        'goalId': goalId,
        'progress': progress,
        'completed': completed,
      };
}
