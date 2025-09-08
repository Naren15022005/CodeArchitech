import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/transaction.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:intl/intl.dart';
import '../services/data_service.dart';

class GeneratedSummaryScreen extends StatefulWidget {
  const GeneratedSummaryScreen({Key? key}) : super(key: key);

  @override
  State<GeneratedSummaryScreen> createState() => _GeneratedSummaryScreenState();
}

class _GeneratedSummaryScreenState extends State<GeneratedSummaryScreen> {
  Box<Business>? businessBox;
  Box<Transaction>? transactionBox;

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
    setState(() {});
  }

  String formatCurrency(num amount) {
    return NumberFormat.currency(
            locale: 'es_ES', symbol: '\$', decimalDigits: 0)
        .format(amount);
  }

  String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  // Obtener total generado de transacciones de forma dinámica
  double get totalGenerated {
    if (transactionBox == null) return 0.0;

    // Sumar todos los ingresos
    double income = transactionBox!.values
        .where((transaction) => transaction.type == 'income')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    // Restar las transferencias usadas (fondos ya utilizados)
    double transfers = transactionBox!.values
        .where((transaction) =>
            transaction.businessId == 'GLOBAL_TRANSFER' &&
            transaction.type == 'expense')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    return income - transfers;
  }

  // Obtener ingresos por negocio
  Map<String, double> getIncomeByBusiness() {
    if (transactionBox == null || businessBox == null) return {};

    Map<String, double> incomes = {};
    final businesses = businessBox!.values.toList();

    for (Business business in businesses) {
      double businessIncome = transactionBox!.values
          .where((transaction) =>
              transaction.type == 'income' &&
              transaction.businessId == business.id)
          .fold(0.0, (sum, transaction) => sum + transaction.amount);

      // Restar reducciones específicas de este negocio
      double businessReductions = transactionBox!.values
          .where((transaction) =>
              transaction.type == 'income_reduction' &&
              transaction.businessId == business.id)
          .fold(0.0, (sum, transaction) => sum + transaction.amount);

      double netIncome = businessIncome - businessReductions;

      if (netIncome > 0) {
        incomes[business.name] = netIncome;
      }
    }

    return incomes;
  }

  // Obtener ingresos por mes
  Map<String, double> getIncomeByMonth() {
    if (transactionBox == null) return {};

    Map<String, double> monthlyIncome = {};

    for (Transaction transaction in transactionBox!.values) {
      if (transaction.type == 'income' &&
          transaction.businessId != 'capital_transfer') {
        try {
          DateTime transactionDate = DateTime.parse(transaction.date);
          String monthKey = DateFormat('MMM yyyy').format(transactionDate);
          monthlyIncome[monthKey] =
              (monthlyIncome[monthKey] ?? 0) + transaction.amount;
        } catch (e) {
          // Si hay error parseando la fecha, usar fecha actual
          String monthKey = DateFormat('MMM yyyy').format(DateTime.now());
          monthlyIncome[monthKey] =
              (monthlyIncome[monthKey] ?? 0) + transaction.amount;
        }
      }
    }

    return monthlyIncome;
  }

  // Obtener mayor y menor generador de ingresos
  Map<String, dynamic> getIncomeExtremes() {
    Map<String, double> businessIncomes = getIncomeByBusiness();

    if (businessIncomes.isEmpty) {
      return {'highest': null, 'lowest': null};
    }

    String highestBusiness = '';
    String lowestBusiness = '';
    double highestAmount = 0;
    double lowestAmount = double.infinity;

    businessIncomes.forEach((business, amount) {
      if (amount > highestAmount) {
        highestAmount = amount;
        highestBusiness = business;
      }
      if (amount < lowestAmount) {
        lowestAmount = amount;
        lowestBusiness = business;
      }
    });

    return {
      'highest': {'business': highestBusiness, 'amount': highestAmount},
      'lowest': {'business': lowestBusiness, 'amount': lowestAmount}
    };
  }

  // Calcular ROI por negocio
  Map<String, double> getROIByBusiness() {
    if (transactionBox == null || businessBox == null) return {};

    Map<String, double> roiMap = {};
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

      if (investment > 0) {
        double roi = ((income - investment) / investment) * 100;
        roiMap[business.name] = roi;
      }
    }

    return roiMap;
  }

  @override
  Widget build(BuildContext context) {
    final incomeByBusiness = getIncomeByBusiness();
    final incomeByMonth = getIncomeByMonth();
    final extremes = getIncomeExtremes();
    final roiByBusiness = getROIByBusiness();

    return Scaffold(
      backgroundColor: const Color(0xFF19182A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF19182A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FeatherIcons.arrowLeft, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Resumen de Ingresos',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total generado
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
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    FeatherIcons.dollarSign,
                    color: Color(0xFF4ECDC4),
                    size: 32,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Total Generado',
                    style: TextStyle(
                      color: Color(0xFFB6A7FF),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatCurrency(totalGenerated),
                    style: const TextStyle(
                      color: Color(0xFF4ECDC4),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Extremos de ingresos
            if (extremes['highest'] != null) ...[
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
                          const Icon(FeatherIcons.star,
                              color: Color(0xFFFFD93D), size: 24),
                          const SizedBox(height: 8),
                          const Text(
                            'Mejor Negocio',
                            style: TextStyle(
                                color: Color(0xFFB6A7FF), fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            extremes['highest']['business'],
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            formatCurrency(extremes['highest']['amount']),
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
                          const Icon(FeatherIcons.target,
                              color: Color(0xFF74C0FC), size: 24),
                          const SizedBox(height: 8),
                          const Text(
                            'Menor Generador',
                            style: TextStyle(
                                color: Color(0xFFB6A7FF), fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            extremes['lowest']['business'],
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            formatCurrency(extremes['lowest']['amount']),
                            style: const TextStyle(
                                color: Color(0xFF74C0FC),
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

            // Ingresos por negocio con ROI
            if (incomeByBusiness.isNotEmpty) ...[
              const Text(
                'Rendimiento por Negocio',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...incomeByBusiness.entries.map((entry) {
                double percentage = (entry.value / totalGenerated) * 100;
                double roi = roiByBusiness[entry.key] ?? 0;
                Color roiColor = roi >= 0
                    ? const Color(0xFF51cf66)
                    : const Color(0xFFff6b6b);

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF232140),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4ECDC4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(FeatherIcons.trendingUp,
                            color: Colors.white, size: 20),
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
                            Row(
                              children: [
                                Text(
                                  formatCurrency(entry.value),
                                  style: const TextStyle(
                                    color: Color(0xFF4ECDC4),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '(${percentage.toStringAsFixed(1)}%)',
                                  style: const TextStyle(
                                    color: Color(0xFFB6A7FF),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  'ROI: ',
                                  style: const TextStyle(
                                    color: Color(0xFFB6A7FF),
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  '${roi.toStringAsFixed(1)}%',
                                  style: TextStyle(
                                    color: roiColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              const SizedBox(height: 24),
            ],

            // Ingresos por mes (gráfico simple con barras)
            if (incomeByMonth.isNotEmpty) ...[
              const Text(
                'Ingresos por Mes',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF232140),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: incomeByMonth.length,
                        itemBuilder: (context, index) {
                          String month = incomeByMonth.keys.elementAt(index);
                          double amount = incomeByMonth[month]!;
                          double maxAmount = incomeByMonth.values
                              .reduce((a, b) => a > b ? a : b);
                          double barHeight = (amount / maxAmount) * 120;

                          return Container(
                            width: 80,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  formatCurrency(amount),
                                  style: const TextStyle(
                                    color: Color(0xFFB6A7FF),
                                    fontSize: 10,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  width: 40,
                                  height: barHeight,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF4ECDC4),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  month,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
