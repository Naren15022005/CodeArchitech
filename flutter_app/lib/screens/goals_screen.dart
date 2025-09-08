import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/goal.dart';
import '../models/business.dart';
import '../models/transaction.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:intl/intl.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({Key? key}) : super(key: key);

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  Box<Goal>? goalBox;
  Box<Business>? businessBox;
  Box<Transaction>? transactionBox;
  bool isAddingGoal = false;
  Goal? editingGoal;

  // Form fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController targetAmountController = TextEditingController();
  final TextEditingController deadlineController = TextEditingController();
  List<Business> selectedBusinesses = [];

  @override
  void initState() {
    super.initState();
    _initializeBoxes();
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    targetAmountController.dispose();
    deadlineController.dispose();
    super.dispose();
  }

  String formatCurrency(num amount) {
    return NumberFormat.currency(
            locale: 'es_ES', symbol: '\$', decimalDigits: 0)
        .format(amount);
  }

  // Calcular total generado global (considerando transferencias)
  double getTotalGenerated() {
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

  // Calcular dinero disponible real de un negocio específico (ingresos - gastos - transferencias)
  double getBusinessAvailableMoney(String businessId) {
    if (transactionBox == null) return 0.0;

    // Sumar todos los ingresos del negocio
    double income = transactionBox!.values
        .where((transaction) =>
            transaction.type == 'income' &&
            transaction.businessId == businessId)
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    // Restar todos los gastos del negocio
    double expenses = transactionBox!.values
        .where((transaction) =>
            transaction.type == 'expense' &&
            transaction.businessId == businessId)
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    // Restar las reducciones de ingresos (cuando se usa capital de este negocio)
    double incomeReductions = transactionBox!.values
        .where((transaction) =>
            transaction.type == 'income_reduction' &&
            transaction.businessId == businessId)
        .fold(0.0, (sum, transaction) => sum + transaction.amount);

    return income - expenses - incomeReductions;
  }

  // Calcular el progreso de una meta basado en el total generado actual
  double calculateGoalProgress(Goal goal) {
    if (goal.targetAmount <= 0) {
      return 0.0;
    }

    // Todas las metas usan el total generado actual (que ya considera transferencias)
    double totalAvailable = getTotalGenerated();
    double progressPercentage = (totalAvailable / goal.targetAmount) * 100;
    return progressPercentage.clamp(0.0, 100.0);
  }

  // Calcular el dinero total disponible para una meta
  double calculateGoalAvailableMoney(Goal goal) {
    // Todas las metas usan el total generado actual
    return getTotalGenerated();
  }

  void handleAddGoal() {
    if (nameController.text.trim().isEmpty ||
        targetAmountController.text.trim().isEmpty ||
        selectedBusinesses.isEmpty) return;

    final newGoal = Goal(
      title: nameController.text.trim(),
      description: descriptionController.text.trim(),
      targetAmount: double.tryParse(targetAmountController.text) ?? 0,
      deadline: deadlineController.text.trim(),
      businesses: selectedBusinesses
          .map((b) => BusinessGoal(
              businessId: b.id, percentage: 100 / selectedBusinesses.length))
          .toList(),
      progress: editingGoal?.progress ?? 0,
    );

    if (editingGoal != null) {
      final goalKey = goalBox?.keys.firstWhere(
        (key) => goalBox?.get(key)?.title == editingGoal?.title,
        orElse: () => null,
      );
      if (goalKey != null) {
        goalBox?.put(goalKey, newGoal);
      }
      editingGoal = null;
    } else {
      goalBox?.add(newGoal);
    }

    resetForm();
    setState(() {
      isAddingGoal = false;
    });
  }

  void resetForm() {
    nameController.clear();
    descriptionController.clear();
    targetAmountController.clear();
    deadlineController.clear();
    selectedBusinesses.clear();
  }

  void startEditGoal(Goal goal) {
    setState(() {
      editingGoal = goal;
      nameController.text = goal.title;
      descriptionController.text = goal.description ?? '';
      targetAmountController.text = goal.targetAmount.toString();
      deadlineController.text = goal.deadline ?? '';

      // Reconstruct selected businesses from business IDs
      final businesses = businessBox?.values.toList() ?? [];
      if (goal.businesses != null && goal.businesses!.isNotEmpty) {
        selectedBusinesses = businesses
            .where((b) => goal.businesses!.any((bg) => bg.businessId == b.id))
            .toList();
      } else {
        selectedBusinesses.clear();
      }

      isAddingGoal = true;
    });
  }

  void deleteGoal(Goal goal) {
    final goalKey = goalBox?.keys.firstWhere(
      (key) => goalBox?.get(key)?.title == goal.title,
      orElse: () => null,
    );

    if (goalKey != null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: const Color(0xFF232140),
          title: const Text('Eliminar Meta',
              style: TextStyle(color: Colors.white)),
          content: Text(
            '¿Estás seguro de que quieres eliminar la meta "${goal.title}"?',
            style: const TextStyle(color: Color(0xFFB6A7FF)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar',
                  style: TextStyle(color: Color(0xFFB6A7FF))),
            ),
            TextButton(
              onPressed: () {
                goalBox?.delete(goalKey);
                Navigator.pop(context);
                setState(() {});
              },
              child: const Text('Eliminar',
                  style: TextStyle(color: Color(0xFFff6b6b))),
            ),
          ],
        ),
      );
    }
  }

  void _initializeBoxes() async {
    goalBox = Hive.box<Goal>('goals');
    businessBox = Hive.box<Business>('businesses');
    transactionBox = Hive.box<Transaction>('transactions');
    setState(() {});
  }

  void toggleBusinessSelection(Business business) {
    setState(() {
      final exists = selectedBusinesses.any((b) => b.name == business.name);
      if (exists) {
        selectedBusinesses.removeWhere((b) => b.name == business.name);
      } else {
        selectedBusinesses.add(business);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final goals = goalBox?.values.toList() ?? [];
    final businesses = businessBox?.values.toList() ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF19182A),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Metas',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isAddingGoal = !isAddingGoal;
                        if (!isAddingGoal) {
                          resetForm();
                          editingGoal = null;
                        }
                      });
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF51cf66),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Icon(
                        isAddingGoal ? FeatherIcons.x : FeatherIcons.plus,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: isAddingGoal
                  ? SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Form de agregar/editar meta
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF232140),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  editingGoal != null
                                      ? 'Editar Meta'
                                      : 'Nueva Meta',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 20),

                                // Campo nombre
                                TextField(
                                  controller: nameController,
                                  style: const TextStyle(color: Colors.white),
                                  decoration: const InputDecoration(
                                    labelText: 'Nombre de la meta',
                                    labelStyle:
                                        TextStyle(color: Color(0xFFB6A7FF)),
                                    filled: true,
                                    fillColor: Color(0xFF1A1B2E),
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(12)),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Campo descripción
                                TextField(
                                  controller: descriptionController,
                                  style: const TextStyle(color: Colors.white),
                                  maxLines: 3,
                                  decoration: const InputDecoration(
                                    labelText: 'Descripción (opcional)',
                                    labelStyle:
                                        TextStyle(color: Color(0xFFB6A7FF)),
                                    filled: true,
                                    fillColor: Color(0xFF1A1B2E),
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(12)),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Campo monto objetivo
                                TextField(
                                  controller: targetAmountController,
                                  style: const TextStyle(color: Colors.white),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Monto objetivo',
                                    labelStyle:
                                        TextStyle(color: Color(0xFFB6A7FF)),
                                    filled: true,
                                    fillColor: Color(0xFF1A1B2E),
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(12)),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Campo fecha límite
                                TextField(
                                  controller: deadlineController,
                                  style: const TextStyle(color: Colors.white),
                                  decoration: const InputDecoration(
                                    labelText: 'Fecha límite (opcional)',
                                    labelStyle:
                                        TextStyle(color: Color(0xFFB6A7FF)),
                                    filled: true,
                                    fillColor: Color(0xFF1A1B2E),
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(12)),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),

                                // Seleccionar negocios
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      selectedBusinesses.isEmpty
                                          ? 'Selecciona negocios asociados'
                                          : '${selectedBusinesses.length} negocio(s) seleccionado(s)',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFB6A7FF),
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    // Lista de negocios seleccionados
                                    if (selectedBusinesses.isNotEmpty) ...[
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        children:
                                            selectedBusinesses.map((business) {
                                          return Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF51cf66),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(
                                                    FeatherIcons.briefcase,
                                                    size: 16,
                                                    color: Colors.white),
                                                const SizedBox(width: 6),
                                                Text(
                                                  business.name,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                                GestureDetector(
                                                  onTap: () =>
                                                      toggleBusinessSelection(
                                                          business),
                                                  child: const Icon(
                                                      FeatherIcons.x,
                                                      size: 16,
                                                      color: Colors.white),
                                                ),
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                      const SizedBox(height: 16),
                                    ],

                                    // Lista de todos los negocios
                                    Container(
                                      constraints:
                                          const BoxConstraints(maxHeight: 200),
                                      child: SingleChildScrollView(
                                        child: Column(
                                          children: businesses.map((business) {
                                            final isSelected =
                                                selectedBusinesses.any((b) =>
                                                    b.name == business.name);
                                            return GestureDetector(
                                              onTap: () =>
                                                  toggleBusinessSelection(
                                                      business),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(12),
                                                margin: const EdgeInsets.only(
                                                    bottom: 8),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? const Color(0xFF51cf66)
                                                          .withOpacity(0.2)
                                                      : const Color(0xFF1A1B2E),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  border: Border.all(
                                                    color: isSelected
                                                        ? const Color(
                                                            0xFF51cf66)
                                                        : Colors.transparent,
                                                    width: 2,
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      width: 40,
                                                      height: 40,
                                                      decoration: BoxDecoration(
                                                        color: Color(int.parse(
                                                                business.color
                                                                        ?.substring(
                                                                            1,
                                                                            7) ??
                                                                    '51cf66',
                                                                radix: 16) +
                                                            0xFF000000),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                      ),
                                                      child: const Icon(
                                                          FeatherIcons
                                                              .briefcase,
                                                          color: Colors.white,
                                                          size: 20),
                                                    ),
                                                    const SizedBox(width: 12),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            business.name,
                                                            style:
                                                                const TextStyle(
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                          if (business
                                                                  .description
                                                                  ?.isNotEmpty ==
                                                              true)
                                                            Text(
                                                              business
                                                                  .description!,
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                                color: Color(
                                                                    0xFFcccccc),
                                                              ),
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                        ],
                                                      ),
                                                    ),
                                                    Icon(
                                                      isSelected
                                                          ? FeatherIcons.check
                                                          : FeatherIcons.plus,
                                                      color: isSelected
                                                          ? const Color(
                                                              0xFF51cf66)
                                                          : const Color(
                                                              0xFF666666),
                                                      size: 20,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 24),

                                // Botón guardar
                                GestureDetector(
                                  onTap: handleAddGoal,
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF51cf66),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      editingGoal != null
                                          ? 'Actualizar Meta'
                                          : 'Crear Meta',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          // Lista de metas
                          if (goals.isEmpty) ...[
                            Container(
                              padding: const EdgeInsets.all(40),
                              child: const Column(
                                children: [
                                  Icon(FeatherIcons.target,
                                      size: 64, color: Color(0xFF444444)),
                                  SizedBox(height: 20),
                                  Text(
                                    'No tienes metas aún',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF666666),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Crea tu primera meta financiera',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF444444),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ] else ...[
                            // Lista de metas
                            ...goals.map((goal) {
                              final progress = calculateGoalProgress(goal);
                              final availableMoney =
                                  calculateGoalAvailableMoney(goal);
                              return Container(
                                margin: const EdgeInsets.only(
                                    left: 20, right: 20, bottom: 16),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Goal header
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                goal.title,
                                                style: const TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              if (goal.description
                                                      ?.isNotEmpty ==
                                                  true) ...[
                                                const SizedBox(height: 4),
                                                Text(
                                                  goal.description!,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Color(0xFFB6A7FF),
                                                    height: 1.4,
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () => startEditGoal(goal),
                                              child: const Padding(
                                                padding: EdgeInsets.all(8),
                                                child: Icon(FeatherIcons.edit,
                                                    size: 18,
                                                    color: Color(0xFF51cf66)),
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () => deleteGoal(goal),
                                              child: const Padding(
                                                padding: EdgeInsets.all(8),
                                                child: Icon(FeatherIcons.trash2,
                                                    size: 18,
                                                    color: Color(0xFFff6b6b)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 12),

                                    // Goal meta info
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Disponible: ${formatCurrency(availableMoney)}',
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF4ECDC4),
                                              ),
                                            ),
                                            Text(
                                              'Objetivo: ${formatCurrency(goal.targetAmount)}',
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF51cf66),
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (goal.deadline?.isNotEmpty ==
                                            true) ...[
                                          const SizedBox(height: 4),
                                          Text(
                                            'Fecha límite: ${goal.deadline}',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFFFFD43B),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),

                                    const SizedBox(height: 16),

                                    // Progress section
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Progreso',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFFB6A7FF),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          height: 8,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF1A1B2E),
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: FractionallySizedBox(
                                            alignment: Alignment.centerLeft,
                                            widthFactor: progress / 100,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF51cf66),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            '${progress.toStringAsFixed(1)}%',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF666666),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    // Associated businesses
                                    if (goal.businesses?.isNotEmpty ==
                                        true) ...[
                                      const SizedBox(height: 16),
                                      Container(
                                        decoration: const BoxDecoration(
                                          border: Border(
                                              top: BorderSide(
                                                  color: Color(0xFF333333),
                                                  width: 1)),
                                        ),
                                        padding: const EdgeInsets.only(top: 16),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Negocios asociados:',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Color(0xFFB6A7FF),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Wrap(
                                              spacing: 8,
                                              runSpacing: 8,
                                              children: (goal.businesses ?? [])
                                                  .map((b) {
                                                return Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10,
                                                      vertical: 6),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFF1A1B2E),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Container(
                                                        width: 20,
                                                        height: 20,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: const Color(
                                                              0xFF51cf66),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        child: const Icon(
                                                            FeatherIcons
                                                                .briefcase,
                                                            size: 12,
                                                            color:
                                                                Colors.white),
                                                      ),
                                                      const SizedBox(width: 6),
                                                      Text(
                                                        b.businessId,
                                                        style: const TextStyle(
                                                            color:
                                                                Colors.white),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            }).toList(),
                          ],
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
