import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/transaction.dart';
import '../models/goal.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:intl/intl.dart';
import 'investment_summary_screen.dart';
import 'generated_summary_screen.dart';
import '../services/data_service.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  Box<Business>? businessBox;
  Box<Transaction>? transactionBox;
  Box<Goal>? goalBox;

  @override
  void initState() {
    super.initState();
    _initializeBoxes();
    // Listen to DataService changes
    DataService.instance.addListener(_onDataChanged);
  }

  @override
  void dispose() {
    // Remove listener to prevent memory leaks
    DataService.instance.removeListener(_onDataChanged);
    super.dispose();
  }

  void _onDataChanged() {
    if (mounted) {
      setState(() {
        // Refresh the UI when data changes
        _initializeBoxes();
      });
    }
  }

  void _initializeBoxes() async {
    businessBox = Hive.box<Business>('businesses');
    transactionBox = Hive.box<Transaction>('transactions');
    goalBox = Hive.box<Goal>('goals');
    setState(() {});
  }

  String formatCurrency(num amount) {
    return NumberFormat.currency(
            locale: 'es_CO', symbol: '\$', decimalDigits: 0)
        .format(amount);
  }

  String formatPercentage(double value) {
    return '${value.toStringAsFixed(1)}%';
  }

  // Cálculos financieros principales
  double get totalInvested {
    if (transactionBox == null) return 0.0;
    return transactionBox!.values
        .where((transaction) =>
            transaction.type == 'expense' &&
            transaction.businessId != 'capital_transfer')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);
  }

  double get totalGenerated {
    if (transactionBox == null) return 0.0;

    double income = transactionBox!.values
        .where((transaction) =>
            transaction.type == 'income' &&
            transaction.businessId != 'capital_transfer')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    double incomeReductions = transactionBox!.values
        .where((transaction) =>
            transaction.type == 'income_reduction' &&
            transaction.businessId == 'capital_transfer')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    return income - incomeReductions;
  }

  double get netProfit {
    return totalGenerated - totalInvested;
  }

  double get profitMargin {
    if (totalGenerated == 0) return 0.0;
    return (netProfit / totalGenerated) * 100;
  }

  double get roi {
    if (totalInvested == 0) return 0.0;
    return (netProfit / totalInvested) * 100;
  }

  // Análisis por negocio
  Map<String, Map<String, double>> getBusinessAnalytics() {
    if (transactionBox == null || businessBox == null) return {};

    Map<String, Map<String, double>> analytics = {};
    final businesses = businessBox!.values.toList();

    for (Business business in businesses) {
      double investment = transactionBox!.values
          .where((transaction) =>
              transaction.type == 'expense' &&
              transaction.businessId == business.id)
          .fold(0.0, (sum, transaction) => sum + transaction.amount);

      double income = transactionBox!.values
          .where((transaction) =>
              transaction.type == 'income' &&
              transaction.businessId == business.id)
          .fold(0.0, (sum, transaction) => sum + transaction.amount);

      double reductions = transactionBox!.values
          .where((transaction) =>
              transaction.type == 'income_reduction' &&
              transaction.businessId == business.id)
          .fold(0.0, (sum, transaction) => sum + transaction.amount);

      double netIncome = income - reductions;
      double profit = netIncome - investment;
      double businessROI = investment > 0 ? (profit / investment) * 100 : 0;

      analytics[business.name] = {
        'investment': investment,
        'income': netIncome,
        'profit': profit,
        'roi': businessROI,
      };
    }

    return analytics;
  }

  // Estadísticas de metas
  Map<String, dynamic> getGoalStatistics() {
    if (goalBox == null) return {'total': 0, 'achieved': 0, 'progress': 0.0};

    final goals = goalBox!.values.toList();
    int achieved = 0;
    double totalProgress = 0;

    for (Goal goal in goals) {
      double progress = calculateGoalProgress(goal);
      totalProgress += progress;
      if (progress >= 100) achieved++;
    }

    return {
      'total': goals.length,
      'achieved': achieved,
      'progress': goals.isNotEmpty ? totalProgress / goals.length : 0.0,
    };
  }

  double calculateGoalProgress(Goal goal) {
    if (goal.businesses == null ||
        goal.businesses!.isEmpty ||
        goal.targetAmount <= 0) {
      return 0.0;
    }

    double totalAvailable = 0.0;

    for (var businessGoal in goal.businesses!) {
      double businessMoney = getBusinessAvailableMoney(businessGoal.businessId);
      double contribution = businessMoney * (businessGoal.percentage / 100);
      totalAvailable += contribution;
    }

    double progressPercentage = (totalAvailable / goal.targetAmount) * 100;
    return progressPercentage.clamp(0.0, 100.0);
  }

  double getBusinessAvailableMoney(String businessId) {
    if (transactionBox == null) return 0.0;

    double income = transactionBox!.values
        .where((transaction) =>
            transaction.type == 'income' &&
            transaction.businessId == businessId)
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    double incomeReductions = transactionBox!.values
        .where((transaction) =>
            transaction.type == 'income_reduction' &&
            transaction.businessId == businessId)
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    return income - incomeReductions;
  }

  // Mejores y peores performers
  Map<String, dynamic> getBestPerformers() {
    final analytics = getBusinessAnalytics();
    if (analytics.isEmpty) return {};

    String bestROI = '';
    String bestProfit = '';
    double highestROI = double.negativeInfinity;
    double highestProfit = double.negativeInfinity;

    analytics.forEach((business, data) {
      if (data['roi']! > highestROI) {
        highestROI = data['roi']!;
        bestROI = business;
      }
      if (data['profit']! > highestProfit) {
        highestProfit = data['profit']!;
        bestProfit = business;
      }
    });

    return {
      'bestROI': {'name': bestROI, 'value': highestROI},
      'bestProfit': {'name': bestProfit, 'value': highestProfit},
    };
  }

  @override
  Widget build(BuildContext context) {
    final businessAnalytics = getBusinessAnalytics();
    final goalStats = getGoalStatistics();
    final bestPerformers = getBestPerformers();

    return Scaffold(
      backgroundColor: const Color(0xFF19182A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF19182A),
        elevation: 0,
        title: const Text(
          'Analytics',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Métricas principales
            const Text(
              'Resumen Financiero',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    title: 'ROI General',
                    value: formatPercentage(roi),
                    icon: FeatherIcons.trendingUp,
                    color: roi >= 0
                        ? const Color(0xFF51cf66)
                        : const Color(0xFFff6b6b),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricCard(
                    title: 'Margen de Ganancia',
                    value: formatPercentage(profitMargin),
                    icon: FeatherIcons.percent,
                    color: profitMargin >= 0
                        ? const Color(0xFF51cf66)
                        : const Color(0xFFff6b6b),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    title: 'Ganancias Netas',
                    value: formatCurrency(netProfit),
                    icon: FeatherIcons.dollarSign,
                    color: netProfit >= 0
                        ? const Color(0xFF51cf66)
                        : const Color(0xFFff6b6b),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricCard(
                    title: 'Negocios Activos',
                    value: '${businessBox?.values.length ?? 0}',
                    icon: FeatherIcons.briefcase,
                    color: const Color(0xFF4ECDC4),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Accesos rápidos a resúmenes detallados
            const Text(
              'Análisis Detallado',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InvestmentSummaryScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF232140),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.22),
                            offset: const Offset(0, 1),
                            blurRadius: 2.22,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const Icon(FeatherIcons.trendingDown,
                              color: Color(0xFFff6b6b), size: 32),
                          const SizedBox(height: 8),
                          const Text(
                            'Análisis de\nInversiones',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            formatCurrency(totalInvested),
                            style: const TextStyle(
                                color: Color(0xFFff6b6b),
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GeneratedSummaryScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF232140),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.22),
                            offset: const Offset(0, 1),
                            blurRadius: 2.22,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const Icon(FeatherIcons.trendingUp,
                              color: Color(0xFF4ECDC4), size: 32),
                          const SizedBox(height: 8),
                          const Text(
                            'Análisis de\nIngresos',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            formatCurrency(totalGenerated),
                            style: const TextStyle(
                                color: Color(0xFF4ECDC4),
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Mejores performers
            if (bestPerformers.isNotEmpty) ...[
              const Text(
                'Mejores Performers',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF232140),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Icon(FeatherIcons.award,
                              color: Color(0xFFFFD93D), size: 24),
                          const SizedBox(height: 8),
                          const Text(
                            'Mejor ROI',
                            style: TextStyle(
                                color: Color(0xFFB6A7FF), fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            bestPerformers['bestROI']['name'],
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            formatPercentage(
                                bestPerformers['bestROI']['value']),
                            style: const TextStyle(
                                color: Color(0xFFFFD93D),
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF232140),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Icon(FeatherIcons.dollarSign,
                              color: Color(0xFF51cf66), size: 24),
                          const SizedBox(height: 8),
                          const Text(
                            'Mayor Ganancia',
                            style: TextStyle(
                                color: Color(0xFFB6A7FF), fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            bestPerformers['bestProfit']['name'],
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            formatCurrency(
                                bestPerformers['bestProfit']['value']),
                            style: const TextStyle(
                                color: Color(0xFF51cf66),
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],

            // Estadísticas de metas
            const Text(
              'Progreso de Metas',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF232140),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.22),
                    offset: const Offset(0, 1),
                    blurRadius: 2.22,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            '${goalStats['total']}',
                            style: const TextStyle(
                              color: Color(0xFF4ECDC4),
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Metas Totales',
                            style: TextStyle(
                                color: Color(0xFFB6A7FF), fontSize: 12),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            '${goalStats['achieved']}',
                            style: const TextStyle(
                              color: Color(0xFF51cf66),
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Completadas',
                            style: TextStyle(
                                color: Color(0xFFB6A7FF), fontSize: 12),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            formatPercentage(goalStats['progress']),
                            style: const TextStyle(
                              color: Color(0xFFFFD93D),
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Progreso Promedio',
                            style: TextStyle(
                                color: Color(0xFFB6A7FF), fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Performance por negocio
            if (businessAnalytics.isNotEmpty) ...[
              const Text(
                'Performance por Negocio',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...businessAnalytics.entries.map((entry) {
                final data = entry.value;
                final profit = data['profit']!;
                final roi = data['roi']!;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF232140),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: profit >= 0
                                  ? const Color(0xFF51cf66)
                                  : const Color(0xFFff6b6b),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              FeatherIcons.briefcase,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entry.key,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Ganancia: ${formatCurrency(profit)}',
                                  style: TextStyle(
                                    color: profit >= 0
                                        ? const Color(0xFF51cf66)
                                        : const Color(0xFFff6b6b),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'ROI',
                                style: const TextStyle(
                                    color: Color(0xFFB6A7FF), fontSize: 12),
                              ),
                              Text(
                                formatPercentage(roi),
                                style: TextStyle(
                                  color: roi >= 0
                                      ? const Color(0xFF4ECDC4)
                                      : const Color(0xFFff6b6b),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF232140),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.22),
            offset: const Offset(0, 1),
            blurRadius: 2.22,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFB6A7FF),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
