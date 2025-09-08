import '../models/business.dart';
import '../models/entry.dart';
import '../models/goal.dart';
import '../models/goal_result.dart';

/// Servicio simulado de base de datos para desarrollo inicial.
class DbService {
  // Simulación de datos en memoria
  final List<Business> _businesses = [];
  final List<Entry> _entries = [];
  final List<Goal> _goals = [];
  final List<GoalResult> _goalResults = [];

  // Singleton
  static final DbService _instance = DbService._internal();
  factory DbService() => _instance;
  DbService._internal();

  // Métodos de ejemplo
  List<Business> getBusinesses() => _businesses;
  void addBusiness(Business business) => _businesses.add(business);

  List<Entry> getEntriesForBusiness(String businessId) =>
      _entries.where((e) => e.businessId == businessId).toList();
  void addEntry(Entry entry) => _entries.add(entry);

  List<Goal> getGoalsForBusiness(String businessId) => _goals
      .where(
          (g) => g.businesses?.any((b) => b.businessId == businessId) ?? false)
      .toList();
  void addGoal(Goal goal) => _goals.add(goal);

  GoalResult? getGoalResult(String goalId) => _goalResults.firstWhere(
      (gr) => gr.goalId == goalId,
      orElse: () => GoalResult(goalId: goalId, progress: 0, completed: false));
  void addGoalResult(GoalResult goalResult) => _goalResults.add(goalResult);
}
