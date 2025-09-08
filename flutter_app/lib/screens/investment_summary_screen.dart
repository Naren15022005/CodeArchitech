import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/transaction.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:intl/intl.dart';
import '../services/data_service.dart';

class InvestmentSummaryScreen extends StatefulWidget {
  const InvestmentSummaryScreen({Key? key}) : super(key: key);

  @override
  State<InvestmentSummaryScreen> createState() =>
      _InvestmentSummaryScreenState();
}

class _InvestmentSummaryScreenState extends State<InvestmentSummaryScreen> {
  Box<Business>? businessBox;
  Box<Transaction>? transactionBox;

  @override
  void initState() {
    super.initState();
    _initializeBoxes();
    // Listen to DataService changes
    DataService.instance.addListener(_onDataChanged);
    // DEBUG: Imprimir todas las transacciones de tipo 'expense' para depuración
    Future.delayed(Duration.zero, () {
      final box = Hive.box<Transaction>('transactions');
      print('==== LISTA DE TRANSACCIONES DE TIPO EXPENSE ====');
      for (var t in box.values) {
        if (t.type == 'expense') {
          print(
              'ID: \\${t.id} | businessId: \\${t.businessId} | amount: \\${t.amount} | desc: \\${t.description} | fecha: \\${t.date}');
        }
      }
      print('===============================================');
    });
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
    return DateFormat('dd MMM yyyy', 'es_ES').format(date);
  }

  // Obtener total invertido
  double get totalInvested {
    if (transactionBox == null) return 0.0;
    return transactionBox!.values
        .where((transaction) =>
            transaction.type == 'expense' &&
            transaction.businessId != 'capital_transfer' &&
            transaction.businessId != 'GLOBAL_TRANSFER')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);
  }

  // Obtener inversiones por negocio
  Map<String, double> getInvestmentsByBusiness() {
    if (transactionBox == null || businessBox == null) return {};

    Map<String, double> investments = {};
    final businesses = businessBox!.values.toList();

    for (Business business in businesses) {
      double businessInvestment = transactionBox!.values
          .where((transaction) =>
              transaction.type == 'expense' &&
              transaction.businessId == business.id)
          .fold(0.0, (sum, transaction) => sum + transaction.amount);

      if (businessInvestment > 0) {
        investments[business.name] = businessInvestment;
      }
    }

    return investments;
  }

  // Obtener inversiones por mes
  Map<String, double> getInvestmentsByMonth() {
    if (transactionBox == null) return {};

    Map<String, double> monthlyInvestments = {};

    for (Transaction transaction in transactionBox!.values) {
      if (transaction.type == 'expense' &&
          transaction.businessId != 'capital_transfer') {
        try {
          DateTime transactionDate = DateTime.parse(transaction.date);
          String monthKey = DateFormat('MMM yyyy').format(transactionDate);
          monthlyInvestments[monthKey] =
              (monthlyInvestments[monthKey] ?? 0) + transaction.amount;
        } catch (e) {
          // Si hay error parseando la fecha, usar fecha actual
          String monthKey = DateFormat('MMM yyyy').format(DateTime.now());
          monthlyInvestments[monthKey] =
              (monthlyInvestments[monthKey] ?? 0) + transaction.amount;
        }
      }
    }

    return monthlyInvestments;
  }

  // Obtener mayor y menor inversión
  Map<String, dynamic> getInvestmentExtremes() {
    Map<String, double> businessInvestments = getInvestmentsByBusiness();

    if (businessInvestments.isEmpty) {
      return {'highest': null, 'lowest': null};
    }

    String highestBusiness = '';
    String lowestBusiness = '';
    double highestAmount = 0;
    double lowestAmount = double.infinity;

    businessInvestments.forEach((business, amount) {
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

  void deleteGlobalTransferTransactions() async {
    final box = Hive.box<Transaction>('transactions');
    final keysToDelete = <dynamic>[];
    for (var key in box.keys) {
      final t = box.get(key);
      if (t != null &&
          t.type == 'expense' &&
          t.businessId == 'GLOBAL_TRANSFER') {
        keysToDelete.add(key);
      }
    }
    for (var key in keysToDelete) {
      await box.delete(key);
    }
    print(
        '✅ Eliminadas todas las transacciones con businessId GLOBAL_TRANSFER');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final investmentsByBusiness = getInvestmentsByBusiness();
    final investmentsByMonth = getInvestmentsByMonth();
    final extremes = getInvestmentExtremes();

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
          'Resumen de Inversiones',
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
            // Total invertido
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
                    FeatherIcons.trendingUp,
                    color: Color(0xFFff6b6b),
                    size: 32,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Total Invertido',
                    style: TextStyle(
                      color: Color(0xFFB6A7FF),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatCurrency(totalInvested),
                    style: const TextStyle(
                      color: Color(0xFFff6b6b),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Extremos de inversión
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
                          const Icon(FeatherIcons.award,
                              color: Color(0xFF51cf66), size: 24),
                          const SizedBox(height: 8),
                          const Text(
                            'Mayor Inversión',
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
                                color: Color(0xFF51cf66),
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
                          const Icon(FeatherIcons.minimize,
                              color: Color(0xFF4ECDC4), size: 24),
                          const SizedBox(height: 8),
                          const Text(
                            'Menor Inversión',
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
                                color: Color(0xFF4ECDC4),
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

            // Inversiones por negocio
            if (investmentsByBusiness.isNotEmpty) ...[
              const Text(
                'Inversiones por Negocio',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...investmentsByBusiness.entries.map((entry) {
                double percentage = (entry.value / totalInvested) * 100;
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
                          color: const Color(0xFF51cf66),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(FeatherIcons.briefcase,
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
                                    color: Color(0xFFff6b6b),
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
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              const SizedBox(height: 24),
            ],

            // Inversiones por mes (gráfico simple con barras)
            if (investmentsByMonth.isNotEmpty) ...[
              const Text(
                'Inversiones por Mes',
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
                        itemCount: investmentsByMonth.length,
                        itemBuilder: (context, index) {
                          String month =
                              investmentsByMonth.keys.elementAt(index);
                          double amount = investmentsByMonth[month]!;
                          double maxAmount = investmentsByMonth.values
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
                                    color: const Color(0xFFff6b6b),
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: deleteGlobalTransferTransactions,
        icon: Icon(Icons.delete_forever),
        label: Text('Borrar GLOBAL_TRANSFER'),
        backgroundColor: Colors.redAccent,
      ),
    );
  }
}
