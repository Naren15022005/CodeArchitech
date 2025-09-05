import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/transaction.dart';
import '../models/goal.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:intl/intl.dart';

class BusinessDetailScreen extends StatefulWidget {
  final Business business;

  const BusinessDetailScreen({Key? key, required this.business}) : super(key: key);

  @override
  State<BusinessDetailScreen> createState() => _BusinessDetailScreenState();
}

class _BusinessDetailScreenState extends State<BusinessDetailScreen> {
  Box<Transaction>? transactionBox;
  Box<Goal>? goalBox;
  List<Transaction> transactions = [];
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Header (same as arriba)
                Container(
                  color: const Color(0xFF232140),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(FeatherIcons.arrowLeft, color: Colors.white, size: 24),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: businessColor,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Icon(
                                _getBusinessIconData(_getBusinessType()['icon']),
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.business.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    _getBusinessType()['label'],
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFFcccccc),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // ...resto del contenido...
              ],
            ),
          ),
          if (isModalVisible)
            // ...modal de agregar transacción...
            Container(), // Aquí va el modal real
        ],
      ),
    }

    final newTransaction = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: numericAmount,
      description: descriptionController.text.trim(),
      type: selectedType,
      businessId: widget.business.id,
      date: DateTime.now().toIso8601String(),
    );

    transactionBox?.add(newTransaction);
    
    // Reset form
    amountController.clear();
    descriptionController.clear();
    selectedType = 'income';
    setState(() {
      isModalVisible = false;
    });
    
    _loadData();
  }

  void _deleteTransaction(Transaction transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232140),
        title: const Text('Eliminar Transacción', style: TextStyle(color: Colors.white)),
        content: const Text(
          '¿Estás seguro de que quieres eliminar esta transacción?',
          style: TextStyle(color: Color(0xFFB6A7FF)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFF666666))),
          ),
          TextButton(
            onPressed: () {
              final transactionKey = transactionBox?.keys.firstWhere(
                (key) => transactionBox?.get(key)?.id == transaction.id,
                orElse: () => null,
              );
              if (transactionKey != null) {
                transactionBox?.delete(transactionKey);
                _loadData();
              }
              Navigator.pop(context);
            },
            child: const Text('Eliminar', style: TextStyle(color: Color(0xFFff6b6b))),
          ),
        ],
      ),
    );
  }

  // Calcular estadísticas
  double get totalIncome => transactions
      .where((t) => t.type == 'income')
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpenses => transactions
      .where((t) => t.type == 'expense')
      .fold(0.0, (sum, t) => sum + t.amount);

  double get netProfit => totalIncome - totalExpenses;

  Map<String, dynamic> _getBusinessType() {
    final businessTypes = [
      {'key': 'retail', 'label': 'Retail', 'icon': 'storefront'},
      {'key': 'food', 'label': 'Comida', 'icon': 'food'},
      {'key': 'tech', 'label': 'Tecnología', 'icon': 'laptop'},
      {'key': 'health', 'label': 'Salud', 'icon': 'heart-pulse'},
      {'key': 'education', 'label': 'Educación', 'icon': 'school'},
      {'key': 'finance', 'label': 'Finanzas', 'icon': 'bank'},
      {'key': 'transport', 'label': 'Transporte', 'icon': 'car'},
      {'key': 'entertainment', 'label': 'Entretenimiento', 'icon': 'music-note'},
      {'key': 'services', 'label': 'Servicios', 'icon': 'handshake'},
      {'key': 'other', 'label': 'Otro', 'icon': 'briefcase'},
    ];

    return businessTypes.firstWhere(
      (t) => t['key'] == widget.business.type,
      orElse: () => {'key': 'other', 'label': 'Otro', 'icon': 'briefcase'},
    );
  }

  IconData _getBusinessIconData(String iconName) {
    switch (iconName) {
      case 'storefront': return FeatherIcons.shoppingBag;
      case 'food': return FeatherIcons.coffee;
      case 'laptop': return FeatherIcons.monitor;
      case 'heart-pulse': return FeatherIcons.heart;
      case 'school': return FeatherIcons.bookOpen;
      case 'bank': return FeatherIcons.dollarSign;
      case 'car': return FeatherIcons.truck;
      case 'music-note': return FeatherIcons.music;
      case 'handshake': return FeatherIcons.users;
      default: return FeatherIcons.briefcase;
    }
  }

  @override
  Widget build(BuildContext context) {
    final businessType = _getBusinessType();
    final businessColor = Color(int.parse(
      (widget.business.color ?? '#51cf66').substring(1, 7), 
      radix: 16
    ) + 0xFF000000);

    return Scaffold(
      backgroundColor: const Color(0xFF19182A),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: const Color(0xFF232140),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(FeatherIcons.arrowLeft, color: Colors.white, size: 24),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: businessColor,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(
                            _getBusinessIconData(businessType['icon']),
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.business.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                businessType['label'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFFB6A7FF),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isModalVisible = true;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF51cf66),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(FeatherIcons.plus, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Descripción del negocio
                    if (widget.business.description?.isNotEmpty == true) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF232140),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Descripción',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.business.description!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFFB6A7FF),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // Estadísticas financieras
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF232140),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Resumen Financiero',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF51cf66).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: const Icon(FeatherIcons.trendingUp, color: Color(0xFF51cf66), size: 20),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Ingresos',
                                      style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                          .format(totalIncome),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF51cf66),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFff6b6b).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: const Icon(FeatherIcons.trendingDown, color: Color(0xFFff6b6b), size: 20),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Egresos',
                                      style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                          .format(totalExpenses),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFff6b6b),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFB6A7FF).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: const Icon(FeatherIcons.dollarSign, color: Color(0xFFB6A7FF), size: 20),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Ganancia Neta',
                                      style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                          .format(netProfit),
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: netProfit >= 0 ? const Color(0xFF51cf66) : const Color(0xFFff6b6b),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Metas relacionadas
                    if (relatedGoals.isNotEmpty) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF232140),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Contribución a Metas',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      const Text(
                                        '📥 ',
                                        style: TextStyle(fontSize: 13),
                                      ),
                                      const Text(
                                        'Bruto: ',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                            .format(totalIncome),
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFFcccccc),
                                        ),
                                      ),
                                      const Text(
                                        ' (se suma a la meta)',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFFcccccc),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Text(
                                        '📤 ',
                                        style: TextStyle(fontSize: 13),
                                      ),
                                      const Text(
                                        'Neto: ',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                            .format(netProfit),
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFFcccccc),
                                        ),
                                      ),
                                      const Text(
                                        ' (ganancia real)',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFFcccccc),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            ...relatedGoals.map((goal) {
                              bool isBusinessGoal = goal.businesses != null && goal.businesses!.isNotEmpty && goal.businesses!.first is BusinessGoal;
                              bool isStringGoal = goal.businesses != null && goal.businesses!.isNotEmpty && goal.businesses!.first is String;
                              double contributionAmount = 0;
                              double progressPercentage = 0;
                              double? percentage;
                              if (isBusinessGoal) {
                                final businessInGoal = goal.businesses!.cast<BusinessGoal?>().firstWhere(
                                  (b) => b != null && b.businessId == widget.business.id,
                                  orElse: () => null,
                                );
                                percentage = businessInGoal?.percentage;
                                if (percentage != null) {
                                  contributionAmount = (totalIncome * percentage / 100).roundToDouble();
                                  progressPercentage = (contributionAmount / goal.targetAmount * 100).clamp(0.0, 100.0);
                                }
                              } else if (isStringGoal) {
                                // Si solo es una lista de IDs, no hay porcentaje
                                contributionAmount = totalIncome;
                                progressPercentage = (contributionAmount / goal.targetAmount * 100).clamp(0.0, 100.0);
                              }
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1B2E),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(goal.title,
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  )),
                                              if (percentage != null)
                                                Text('Aporte: ${percentage.toStringAsFixed(1)}%',
                                                    style: const TextStyle(fontSize: 13, color: Color(0xFFcccccc))),
                                              if (goal.description != null)
                                                Text(goal.description!,
                                                    style: const TextStyle(fontSize: 13, color: Color(0xFFcccccc))),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(contributionAmount),
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Text('${progressPercentage.toStringAsFixed(1)}%',
                                                style: const TextStyle(fontSize: 13, color: Color(0xFFcccccc))),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    LinearProgressIndicator(
                                      value: progressPercentage / 100,
                                      backgroundColor: const Color(0xFF333333),
                                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF51cf66)),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ],
                        ),
                      ),
                    ],

                    // Lista de transacciones
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.only(bottom: 40),
                      decoration: BoxDecoration(
                        color: const Color(0xFF232140),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Transacciones Recientes',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 16),
                          if (transactions.isEmpty) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 40),
                              child: const Column(
                                children: [
                                  Icon(FeatherIcons.dollarSign, size: 48, color: Color(0xFF444444)),
                                  SizedBox(height: 16),
                                  Text(
                                    'No hay transacciones aún',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF666666),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Agrega ingresos y egresos para comenzar a hacer seguimiento',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF444444),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ] else ...[
                            ...(() {
                              final txs = transactions.toList();
                              txs.sort((a, b) => DateTime.parse(b.date).compareTo(DateTime.parse(a.date)));
                              return txs.take(10).map((transaction) => Container(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                decoration: const BoxDecoration(
                                  border: Border(bottom: BorderSide(color: Color(0xFF333333), width: 1)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Icon(
                                        transaction.type == 'income' ? FeatherIcons.trendingUp : FeatherIcons.trendingDown,
                                        size: 16,
                                        color: transaction.type == 'income' ? const Color(0xFF51cf66) : const Color(0xFFff6b6b),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            transaction.description,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            DateFormat('dd/MM/yyyy').format(DateTime.parse(transaction.date)),
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF666666),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${transaction.type == 'income' ? '+' : '-'}${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(transaction.amount)}',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: transaction.type == 'income' ? const Color(0xFF51cf66) : const Color(0xFFff6b6b),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        GestureDetector(
                                          onTap: () => _deleteTransaction(transaction),
                                          child: Container(
                                            padding: const EdgeInsets.all(4),
                                            child: const Icon(FeatherIcons.trash2, size: 14, color: Color(0xFF666666)),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              )).toList();
                            })(),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Modal para agregar transacción
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Header (same as above)
                Container(
                  color: const Color(0xFF232140),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(FeatherIcons.arrowLeft, color: Colors.white, size: 24),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: businessColor,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Icon(
                                _getBusinessIconData(businessType['icon']),
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.business.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    businessType['label'],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFFB6A7FF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isModalVisible = true;
                          });
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF51cf66),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(FeatherIcons.plus, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Descripción del negocio
                        if (widget.business.description?.isNotEmpty == true) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF232140),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Descripción',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  widget.business.description!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFFB6A7FF),
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        // Estadísticas financieras
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF232140),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Resumen Financiero',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF51cf66).withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(24),
                                          ),
                                          child: const Icon(FeatherIcons.trendingUp, color: Color(0xFF51cf66), size: 20),
                                        ),
                                        const SizedBox(height: 8),
                                        const Text(
                                          'Ingresos',
                                          style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                              .format(totalIncome),
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF51cf66),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFff6b6b).withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(24),
                                          ),
                                          child: const Icon(FeatherIcons.trendingDown, color: Color(0xFFff6b6b), size: 20),
                                        ),
                                        const SizedBox(height: 8),
                                        const Text(
                                          'Egresos',
                                          style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                              .format(totalExpenses),
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFff6b6b),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFB6A7FF).withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(24),
                                          ),
                                          child: const Icon(FeatherIcons.dollarSign, color: Color(0xFFB6A7FF), size: 20),
                                        ),
                                        const SizedBox(height: 8),
                                        const Text(
                                          'Ganancia Neta',
                                          style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                              .format(netProfit),
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: netProfit >= 0 ? const Color(0xFF51cf66) : const Color(0xFFff6b6b),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Metas relacionadas
                        if (relatedGoals.isNotEmpty) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF232140),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Contribución a Metas',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A1B2E),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          const Text(
                                            '📥 ',
                                            style: TextStyle(fontSize: 13),
                                          ),
                                          const Text(
                                            'Bruto: ',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          Text(
                                            NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                                .format(totalIncome),
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: Color(0xFFcccccc),
                                            ),
                                          ),
                                          const Text(
                                            ' (se suma a la meta)',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Color(0xFFcccccc),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Text(
                                            '📤 ',
                                            style: TextStyle(fontSize: 13),
                                          ),
                                          const Text(
                                            'Neto: ',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          Text(
                                            NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0)
                                                .format(netProfit),
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: Color(0xFFcccccc),
                                            ),
                                          ),
                                          const Text(
                                            ' (ganancia real)',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Color(0xFFcccccc),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ...relatedGoals.map((goal) {
                                  final businessInGoal = goal.businesses?.firstWhere(
                                    (b) => b.businessId == widget.business.id,
                                    orElse: () => BusinessGoal(businessId: '', percentage: 0),
                                  );
                                  final contributionAmount = (totalIncome * (businessInGoal?.percentage ?? 0) / 100).round();
                                  final progressPercentage = (contributionAmount / goal.targetAmount * 100).clamp(0.0, 100.0);

                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1A1B2E),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    goal.title,
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w600,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    'Meta: ${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(goal.targetAmount)}',
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Color(0xFFB6A7FF),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  '+${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(contributionAmount)}',
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xFF51cf66),
                                                  ),
                                                ),
                                                Text(
                                                  '${businessInGoal?.percentage ?? 0}% del negocio',
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFF666666),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                const Text(
                                                  'Progreso desde este negocio',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFF888888),
                                                  ),
                                                ),
                                                Text(
                                                  '${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(contributionAmount)} de ${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(goal.targetAmount)}',
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFFcccccc),
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
                                            Container(
                                              height: 6,
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF333333),
                                                borderRadius: BorderRadius.circular(3),
                                              ),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(3),
                                                child: LinearProgressIndicator(
                                                  value: progressPercentage / 100,
                                                  backgroundColor: Colors.transparent,
                                                  valueColor: AlwaysStoppedAnimation<Color>(businessColor),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  '${progressPercentage.toStringAsFixed(1)}%',
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Color(0xFF888888),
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
                            ),
                          ),
                        ],

                        // Lista de transacciones
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 40),
                          decoration: BoxDecoration(
                            color: const Color(0xFF232140),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Transacciones Recientes',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 16),
                              if (transactions.isEmpty) ...[
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 40),
                                  child: const Column(
                                    children: [
                                      Icon(FeatherIcons.dollarSign, size: 48, color: Color(0xFF444444)),
                                      SizedBox(height: 16),
                                      Text(
                                        'No hay transacciones aún',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF666666),
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'Agrega ingresos y egresos para comenzar a hacer seguimiento',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF444444),
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ] else ...[
                                ...transactions
                                    .toList()
                                    ..sort((a, b) => DateTime.parse(b.date).compareTo(DateTime.parse(a.date)))
                                    ..take(10).map((transaction) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    decoration: const BoxDecoration(
                                      border: Border(bottom: BorderSide(color: Color(0xFF333333), width: 1)),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.05),
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Icon(
                                            transaction.type == 'income' ? FeatherIcons.trendingUp : FeatherIcons.trendingDown,
                                            size: 16,
                                            color: transaction.type == 'income' ? const Color(0xFF51cf66) : const Color(0xFFff6b6b),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                transaction.description,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                DateFormat('dd/MM/yyyy').format(DateTime.parse(transaction.date)),
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Color(0xFF666666),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              '${transaction.type == 'income' ? '+' : '-'}${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(transaction.amount)}',
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: transaction.type == 'income' ? const Color(0xFF51cf66) : const Color(0xFFff6b6b),
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            GestureDetector(
                                              onTap: () => _deleteTransaction(transaction),
                                              child: Container(
                                                padding: const EdgeInsets.all(4),
                                                child: const Icon(FeatherIcons.trash2, size: 14, color: Color(0xFF666666)),
                                              ),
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (isModalVisible)
            Container(
              color: Colors.black.withOpacity(0.7),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF232140),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Nueva Transacción',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isModalVisible = false;
                                });
                              },
                              child: const Icon(FeatherIcons.x, size: 24, color: Colors.white),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Type selector
                        Row(
                          children: transactionTypes.map((type) {
                            return Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedType = type['key'];
                                  });
                                },
                                child: Container(
                                  margin: EdgeInsets.only(right: type['key'] == 'income' ? 6 : 0, left: type['key'] == 'expense' ? 6 : 0),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: selectedType == type['key'] ? Color(type['color']) : const Color(0xFF1A1B2E),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(type['icon'], size: 20, color: Colors.white),
                                      const SizedBox(width: 8),
                                      Text(
                                        type['label'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),

                        // Amount field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Monto',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFB6A7FF),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF333333)),
                              ),
                              child: TextField(
                                controller: amountController,
                                style: const TextStyle(color: Colors.white, fontSize: 16),
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: '0.00',
                                  hintStyle: TextStyle(color: Color(0xFF666666)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(16),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Description field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Descripción',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFB6A7FF),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF333333)),
                              ),
                              child: TextField(
                                controller: descriptionController,
                                style: const TextStyle(color: Colors.white, fontSize: 16),
                                decoration: const InputDecoration(
                                  hintText: 'Describe la transacción...',
                                  hintStyle: TextStyle(color: Color(0xFF666666)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(16),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),

                        // Save button
                        GestureDetector(
                          onTap: (amountController.text.trim().isNotEmpty && descriptionController.text.trim().isNotEmpty) 
                              ? _handleAddTransaction 
                              : null,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: (amountController.text.trim().isNotEmpty && descriptionController.text.trim().isNotEmpty)
                                  ? const Color(0xFF51cf66)
                                  : const Color(0xFF444444),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Center(
                              child: Text(
                                'Agregar Transacción',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
