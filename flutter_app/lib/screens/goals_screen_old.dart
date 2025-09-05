import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/goal.dart';
import '../models/business.dart';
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
    goalBox = Hive.box<Goal>('goals');
    businessBox = Hive.box<Business>('businesses');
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
    return NumberFormat.currency(locale: 'es_ES', symbol: '\$', decimalDigits: 0).format(amount);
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
      businesses: selectedBusinesses.map((b) => BusinessGoal(businessId: b.id, percentage: 100 / selectedBusinesses.length)).toList(),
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
      if (goal.businesses != null && goal.businesses!.isNotEmpty && goal.businesses!.first is BusinessGoal) {
        selectedBusinesses = businesses.where((b) => goal.businesses!.any((bg) => bg.businessId == b.id)).toList();
      } else if (goal.businesses != null && goal.businesses!.isNotEmpty && goal.businesses!.first is String) {
        selectedBusinesses = businesses.where((b) => goal.businesses!.contains(b.id)).toList();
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
      goalBox?.delete(goalKey);
      setState(() {});
    }
  }

  void cancelEdit() {
    setState(() {
      editingGoal = null;
      isAddingGoal = false;
    });
    resetForm();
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
                            if (goal.businesses?.isNotEmpty == true) ...[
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
                        isAddingGoal = true;
                      });
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF51cf66),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            offset: const Offset(0, 2),
                            blurRadius: 3.84,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: const Icon(
                        FeatherIcons.plus,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Form Card
                    if (isAddingGoal) ...[
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF232140),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              offset: const Offset(0, 2),
                              blurRadius: 3.84,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              editingGoal != null ? 'Editar Meta' : 'Nueva Meta',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Name input
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF333333)),
                              ),
                              child: TextField(
                                controller: nameController,
                                style: const TextStyle(color: Colors.white, fontSize: 16),
                                decoration: const InputDecoration(
                                  hintText: 'Nombre de la meta',
                                  hintStyle: TextStyle(color: Color(0xFF666666)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(16),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Description input
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF333333)),
                              ),
                              child: TextField(
                                controller: descriptionController,
                                style: const TextStyle(color: Colors.white, fontSize: 16),
                                maxLines: 3,
                                decoration: const InputDecoration(
                                  hintText: 'Descripción (opcional)',
                                  hintStyle: TextStyle(color: Color(0xFF666666)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(16),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Target amount input
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF333333)),
                              ),
                              child: TextField(
                                controller: targetAmountController,
                                style: const TextStyle(color: Colors.white, fontSize: 16),
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: 'Monto objetivo (\$)',
                                  hintStyle: TextStyle(color: Color(0xFF666666)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(16),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Deadline input
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF333333)),
                              ),
                              child: TextField(
                                controller: deadlineController,
                                style: const TextStyle(color: Colors.white, fontSize: 16),
                                decoration: const InputDecoration(
                                  hintText: 'Fecha límite (ej: 2025-12-31)',
                                  hintStyle: TextStyle(color: Color(0xFF666666)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(16),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Business selector
                            GestureDetector(
                              onTap: showBusinessSelectionModal,
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1B2E),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFF333333)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      selectedBusinesses.isEmpty
                                          ? 'Seleccionar negocios'
                                          : '${selectedBusinesses.length} negocio(s) seleccionado(s)',
                                      style: const TextStyle(color: Colors.white, fontSize: 16),
                                    ),
                                    const Icon(FeatherIcons.chevronRight, color: Color(0xFF666666), size: 20),
                                  ],
                                ),
                              ),
                            ),

                            // Selected businesses
                            if (selectedBusinesses.isNotEmpty) ...[
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: selectedBusinesses.map((business) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1A1B2E),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 20,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF51cf66),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: const Icon(FeatherIcons.briefcase, color: Color(0xFF232140), size: 12),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          business.name,
                                          style: const TextStyle(color: Colors.white, fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],

                            const SizedBox(height: 24),

                            // Form actions
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: cancelEdit,
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF666666),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'Cancelar',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: handleAddGoal,
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF51cf66),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Center(
                                        child: Text(
                                          editingGoal != null ? 'Guardar' : 'Crear Meta',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Goals List
                    ...goals.map((goal) {
                      final progress = (goal.progress ?? 0).clamp(0, 100);
                      return Container(
                        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        goal.title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      if (goal.description?.isNotEmpty == true) ...[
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
                                        child: Icon(FeatherIcons.edit, size: 18, color: Color(0xFF51cf66)),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () => deleteGoal(goal),
                                      child: const Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Icon(FeatherIcons.trash2, size: 18, color: Color(0xFFff6b6b)),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            // Goal meta info
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Objetivo: ${formatCurrency(goal.targetAmount)}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF51cf66),
                                  ),
                                ),
                                if (goal.deadline?.isNotEmpty == true) ...[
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
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: FractionallySizedBox(
                                    alignment: Alignment.centerLeft,
                                    widthFactor: progress / 100,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF51cf66),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    '$progress%',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF666666),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Associated businesses
                            if (goal.selectedBusinesses?.isNotEmpty == true) ...[
                              const SizedBox(height: 16),
                              Container(
                                decoration: const BoxDecoration(
                                  border: Border(top: BorderSide(color: Color(0xFF333333), width: 1)),
                                ),
                                padding: const EdgeInsets.only(top: 16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Negocios asociados:',
                                      style: TextStyle(
                                        const SizedBox(height: 16),
                                        Container(
                                          decoration: const BoxDecoration(
                                            border: Border(top: BorderSide(color: Color(0xFF333333), width: 1)),
                                          ),
                                          padding: const EdgeInsets.only(top: 16),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                                children: (goal.businesses ?? []).map((b) {
                                                  return Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                    decoration: BoxDecoration(
                                                      color: const Color(0xFF1A1B2E),
                                                      borderRadius: BorderRadius.circular(16),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Container(
                                                          width: 20,
                                                          height: 20,
                                                          decoration: BoxDecoration(
                                                            color: const Color(0xFF51cf66),
                                                            borderRadius: BorderRadius.circular(10),
                                                          ),
                                                          child: const Icon(FeatherIcons.briefcase, size: 12, color: Colors.white),
                                                        ),
                                                        const SizedBox(width: 6),
                                                        Text(
                                                          b is BusinessGoal ? b.businessId : b.toString(),
                                                          style: const TextStyle(color: Colors.white),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ],
                                          ),
                                        ),
                        padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
                        child: const Column(
                          children: [
                            Icon(FeatherIcons.target, size: 48, color: Color(0xFF666666)),
                            SizedBox(height: 16),
                            Text(
                              'No hay metas definidas',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF666666),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Crea tu primera meta de inversión',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF444444),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showBusinessSelectionModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        decoration: const BoxDecoration(
          color: Color(0xFF232140),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Modal header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF333333), width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Seleccionar Negocios',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(FeatherIcons.x, size: 24, color: Colors.white),
                  ),
                ],
              ),
            ),

            // Business list or empty state
            Flexible(
              child: (businessBox?.values.toList() ?? []).isEmpty
                  ? Container(
                      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
                      child: const Column(
                        children: [
                          Icon(FeatherIcons.alertTriangle, size: 48, color: Color(0xFF666666)),
                          SizedBox(height: 16),
                          Text(
                            'No hay negocios creados',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF666666),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Crea negocios primero para poder asociarlos a tus metas',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF444444),
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: (businessBox?.values.toList() ?? []).length,
                      itemBuilder: (context, index) {
                        final businesses = businessBox?.values.toList() ?? [];
                        final business = businesses[index];
                        final isSelected = selectedBusinesses.any((b) => b.name == business.name);

                        return GestureDetector(
                          onTap: () {
                            toggleBusinessSelection(business);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF2A3B5A) : const Color(0xFF1A1B2E),
                              borderRadius: BorderRadius.circular(12),
                              border: isSelected ? Border.all(color: const Color(0xFF51cf66)) : null,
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
                                  child: const Icon(FeatherIcons.briefcase, color: Color(0xFF232140), size: 24),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        business.name,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                      if (business.description?.isNotEmpty == true) ...[
                                        const SizedBox(height: 2),
                                        Text(
                                          business.description!,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFFB6A7FF),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  isSelected ? FeatherIcons.checkCircle : FeatherIcons.circle,
                                  size: 24,
                                  color: isSelected ? const Color(0xFF51cf66) : const Color(0xFF666666),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Done button
            Container(
              padding: const EdgeInsets.all(20),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF51cf66),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Listo',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
