import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/goal.dart';
import '../models/transaction.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:intl/intl.dart';
import 'business_detail_screen.dart';
import '../services/data_service.dart';
import '../utils/snackbar_helper.dart';
import 'investment_summary_screen.dart';
import 'generated_summary_screen.dart';
import 'analytics_screen.dart';

class DashboardScreen extends StatefulWidget {
  final Function(int)? onNavigateToTab;

  const DashboardScreen({Key? key, this.onNavigateToTab}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Box<Business>? businessBox;
  Box<Goal>? goalBox;
  Box<Transaction>? transactionBox;

  @override
  void initState() {
    super.initState();
    businessBox = Hive.box<Business>('businesses');
    goalBox = Hive.box<Goal>('goals');
    transactionBox = Hive.box<Transaction>('transactions');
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
        businessBox = Hive.box<Business>('businesses');
        goalBox = Hive.box<Goal>('goals');
        transactionBox = Hive.box<Transaction>('transactions');
      });
    }
  }

  void refreshData() {
    setState(() {
      businessBox = Hive.box<Business>('businesses');
      goalBox = Hive.box<Goal>('goals');
      transactionBox = Hive.box<Transaction>('transactions');
    });
  }

  String formatCurrency(num amount) {
    return NumberFormat.currency(
            locale: 'es_CO', symbol: '\$', decimalDigits: 2)
        .format(amount);
  }

  // Calcular total de egresos (dinero invertido) de todos los negocios
  double get totalInvested {
    if (transactionBox == null) return 0.0;
    return transactionBox!.values
        .where((transaction) =>
            transaction.type == 'expense' &&
            transaction.businessId != 'capital_transfer')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);
  }

  // Calcular total de ganancias de transacciones de forma dinámica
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

    return income - transfers; // Ingresos menos transferencias usadas
  } // Obtener negocios activos

  int get activeBusinessCount {
    final businesses = DataService.instance.getAllBusinesses();
    return businesses
        .where((business) => (business.status ?? 'active') == 'active')
        .length;
  }

  // Calcular progreso de una meta específica
  double calculateGoalProgress(Goal goal) {
    if (goal.targetAmount <= 0) {
      return 0.0;
    }

    // Todas las metas usan el total generado actual (que ya considera transferencias)
    double totalAvailable = totalGenerated;
    double progressPercentage = (totalAvailable / goal.targetAmount) * 100;
    return progressPercentage.clamp(0.0, 100.0);
  }

  // Obtener dinero disponible de un negocio específico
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

  @override
  Widget build(BuildContext context) {
    final businesses = DataService.instance.getAllBusinesses();
    final goals = DataService.instance.getAllGoals();

    return Scaffold(
      backgroundColor: const Color(0xFF0e0e1b),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.deepPurple,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          child: const Text('C',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20)),
                        ),
                        const SizedBox(width: 10),
                        const Text('Cosecha',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 22)),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(FeatherIcons.bell,
                              color: Colors.white),
                          onPressed: () {
                            SnackBarHelper.showInfo(context, 'Próximamente',
                                subtitle:
                                    'Sistema de notificaciones en desarrollo');
                          },
                        ),
                        const SizedBox(width: 8),
                        CircleAvatar(
                          backgroundColor: Colors.deepPurpleAccent,
                          child: const Text('JD',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Dashboard Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => _showReinvestmentModal(),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.12)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text('Total Generado',
                                style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.2)),
                            const SizedBox(height: 4),
                            const Text('(Ingresos)',
                                style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500)),
                            const SizedBox(height: 8),
                            Text(formatCurrency(totalGenerated),
                                style: TextStyle(
                                    color: totalGenerated >= 0
                                        ? Colors.white
                                        : const Color(0xFFff6b6b),
                                    fontSize: 42,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(
                                activeBusinessCount > 0
                                    ? '$activeBusinessCount negocio(s) activo(s)'
                                    : 'Sin negocios activos',
                                style: const TextStyle(
                                    color: Color(0xFF51cf66),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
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
                                  builder: (context) =>
                                      const InvestmentSummaryScreen(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.08)),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFff6b6b),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(FeatherIcons.dollarSign,
                                        color: Colors.white, size: 16),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text('Total Invertido',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 2),
                                  Text(formatCurrency(totalInvested),
                                      style: const TextStyle(
                                          color: Color(0xFFff6b6b),
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold)),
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
                                  builder: (context) =>
                                      const GeneratedSummaryScreen(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.08)),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF51cf66),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(FeatherIcons.trendingUp,
                                        color: Colors.white, size: 16),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text('Total Generado',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 2),
                                  Text(formatCurrency(totalGenerated),
                                      style: const TextStyle(
                                          color: Color(0xFF51cf66),
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Quick Actions
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _QuickActionButton(
                        icon: FeatherIcons.plus,
                        label: 'Agregar',
                        onTap: () => widget.onNavigateToTab?.call(1)),
                    _QuickActionButton(
                        icon: FeatherIcons.edit,
                        label: 'Editar',
                        onTap: () => widget.onNavigateToTab?.call(1)),
                    _QuickActionButton(
                        icon: FeatherIcons.barChart2,
                        label: 'Analytics',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AnalyticsScreen(),
                            ),
                          );
                        }),
                    _QuickActionButton(
                        icon: FeatherIcons.settings,
                        label: 'Ajustes',
                        onTap: () {}),
                  ],
                ),
              ),
              // Mis Negocios
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(FeatherIcons.barChart,
                                color: Color(0xFFB6A7FF), size: 18),
                            const SizedBox(width: 6),
                            const Text('Mis Negocios',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        TextButton(
                          onPressed: () => widget.onNavigateToTab?.call(1),
                          child: const Text('Ver todos',
                              style: TextStyle(
                                  color: Color(0xFFB6A7FF),
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    businesses.isEmpty
                        ? Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(vertical: 40),
                            child: Column(
                              children: const [
                                Icon(FeatherIcons.briefcase,
                                    size: 48, color: Color(0xFF444444)),
                                SizedBox(height: 12),
                                Text('No hay negocios aún',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF666666))),
                                SizedBox(height: 4),
                                Text('Agrega tu primer negocio para empezar',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF444444))),
                              ],
                            ),
                          )
                        : Column(
                            children: businesses
                                .take(3)
                                .map((b) => _BusinessItem(
                                      business: b,
                                      onUpdate: refreshData,
                                    ))
                                .toList(),
                          ),
                  ],
                ),
              ),
              // Metas de Inversión
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(FeatherIcons.target,
                                color: Color(0xFFB6A7FF), size: 18),
                            const SizedBox(width: 6),
                            const Text('Metas de Inversión',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        TextButton(
                          onPressed: () => widget.onNavigateToTab?.call(2),
                          child: const Text('Gestionar',
                              style: TextStyle(
                                  color: Color(0xFFB6A7FF),
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    goals.isEmpty
                        ? Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(vertical: 30),
                            child: Column(
                              children: const [
                                Icon(FeatherIcons.target,
                                    size: 32, color: Color(0xFF444444)),
                                SizedBox(height: 8),
                                Text('No hay metas definidas',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF666666))),
                              ],
                            ),
                          )
                        : Column(
                            children: goals
                                .take(2)
                                .map((g) => _GoalItem(
                                      goal: g,
                                      progress: calculateGoalProgress(g),
                                    ))
                                .toList(),
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showReinvestmentModal() {
    if (totalGenerated <= 0) {
      // Si no hay ingresos generados, mostrar mensaje informativo
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: const Color(0xFF1a1a2e),
            title: const Text('Sin Ingresos Generados',
                style: TextStyle(color: Colors.white)),
            content: const Text(
                'No tienes ingresos disponibles para reinvertir en este momento.',
                style: TextStyle(color: Colors.white70)),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Entendido',
                    style: TextStyle(color: Colors.deepPurple)),
              ),
            ],
          );
        },
      );
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          title: const Text('Reinvertir Ingresos Generados',
              style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total generado: ${formatCurrency(totalGenerated)}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Text(
                  '¿Quieres usar estos ingresos para crear un nuevo negocio?',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              const Text(
                  'Al confirmar, estos ingresos se transferirán como inversión inicial del nuevo negocio.',
                  style: TextStyle(color: Colors.white54, fontSize: 12)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar',
                  style: TextStyle(color: Colors.white70)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _createBusinessWithCapital();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              child: const Text('Crear Negocio',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _createBusinessWithCapital() {
    // Por ahora, mostrar mensaje informativo sobre cómo usar el capital
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          title: const Text('Crear Negocio',
              style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total disponible: ${formatCurrency(totalGenerated)}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Text('Ve a la pestaña "Negocios" y crea un nuevo negocio.',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              const Text('Recuerda usar estos ingresos como inversión inicial.',
                  style: TextStyle(color: Colors.white54, fontSize: 12)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Entendido',
                  style: TextStyle(color: Colors.deepPurple)),
            ),
          ],
        );
      },
    );
  }
}

// Botón de acción rápida
class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFFB6A7FF), size: 22),
              const SizedBox(height: 4),
              Text(label,
                  style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}

// Item de negocio
class _BusinessItem extends StatelessWidget {
  final Business business;
  final VoidCallback? onUpdate;

  const _BusinessItem({required this.business, this.onUpdate});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                BusinessDetailScreen(business: business),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1.0, 0.0),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                )),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 250),
          ),
        );
        // Actualizar datos cuando regresa de la pantalla de detalle
        if (onUpdate != null) {
          onUpdate!();
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF19182A),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _getBusinessStatusColor(business.status ?? 'active'),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_getBusinessStatusIcon(business.status ?? 'active'),
                  color: const Color(0xFF232140), size: 22),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(business.name,
                            style: TextStyle(
                                color: business.status == 'completed'
                                    ? Colors.grey
                                    : Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _getBusinessStatusColor(
                                  business.status ?? 'active')
                              .withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _getBusinessStatusText(business.status ?? 'active'),
                          style: TextStyle(
                            color: _getBusinessStatusColor(
                                business.status ?? 'active'),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(business.description ?? '',
                      style: TextStyle(
                          color: business.status == 'completed'
                              ? Colors.grey.shade600
                              : const Color(0xFFB6A7FF),
                          fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text('Tap para ver',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
                Text('Detalles',
                    style: TextStyle(
                        color: Color(0xFF5EDB89),
                        fontSize: 13,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getBusinessStatusColor(String status) {
    switch (status) {
      case 'active':
        return const Color(0xFF51cf66);
      case 'completed':
        return Colors.grey;
      case 'paused':
        return Colors.orange;
      default:
        return const Color(0xFF51cf66);
    }
  }

  IconData _getBusinessStatusIcon(String status) {
    switch (status) {
      case 'active':
        return FeatherIcons.briefcase;
      case 'completed':
        return FeatherIcons.check;
      case 'paused':
        return FeatherIcons.pause;
      default:
        return FeatherIcons.briefcase;
    }
  }

  String _getBusinessStatusText(String status) {
    switch (status) {
      case 'active':
        return 'ACTIVO';
      case 'completed':
        return 'FINALIZADO';
      case 'paused':
        return 'PAUSADO';
      default:
        return 'ACTIVO';
    }
  }
}

// Item de meta
class _GoalItem extends StatelessWidget {
  final Goal goal;
  final double progress;

  const _GoalItem({required this.goal, required this.progress});

  @override
  Widget build(BuildContext context) {
    final progressInt = progress.round().clamp(0, 100);
    final currentAmount = (goal.targetAmount * (progress / 100));
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF19182A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(FeatherIcons.target,
                  color: Color(0xFFB6A7FF), size: 16),
              const SizedBox(width: 6),
              Expanded(
                  child: Text(goal.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15))),
              Text('${progressInt}%',
                  style: const TextStyle(
                      color: Color(0xFFB6A7FF),
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
            ],
          ),
          const SizedBox(height: 6),
          Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFF232140),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              Container(
                height: 8,
                width:
                    (progress / 100) * MediaQuery.of(context).size.width * 0.7,
                decoration: BoxDecoration(
                  color: const Color(0xFF5EDB89),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  'Meta: ${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(goal.targetAmount)}',
                  style:
                      const TextStyle(color: Color(0xFFB6A7FF), fontSize: 13)),
              Text(
                  'Actual: ${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 0).format(currentAmount)}',
                  style: const TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}
