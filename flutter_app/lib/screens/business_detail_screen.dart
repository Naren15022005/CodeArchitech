import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/transaction.dart';
import '../models/goal.dart';
import '../services/data_service.dart';
import '../utils/snackbar_helper.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:intl/intl.dart';

class BusinessDetailScreen extends StatefulWidget {
  final Business business;

  const BusinessDetailScreen({Key? key, required this.business})
      : super(key: key);

  @override
  State<BusinessDetailScreen> createState() => _BusinessDetailScreenState();
}

class _BusinessDetailScreenState extends State<BusinessDetailScreen> {
  Box<Transaction>? transactionBox;
  Box<Goal>? goalBox;
  List<Transaction> transactions = [];
  List<Goal> relatedGoals = [];
  bool isModalVisible = false;
  bool isStatusModalVisible = false;
  bool isEditMode = false;
  Transaction? editingTransaction;

  // Form fields
  final TextEditingController amountController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String selectedType = 'income';
  bool useAvailableFunds = false;

  // Business status management
  String _businessStatus = 'active';

  String get businessStatus => _businessStatus;

  // Business statuses
  final List<Map<String, dynamic>> businessStatuses = [
    {
      'key': 'active',
      'label': 'Activo',
      'icon': FeatherIcons.play,
      'color': 0xFF51cf66,
      'description': 'El negocio está en funcionamiento'
    },
    {
      'key': 'paused',
      'label': 'Pausado',
      'icon': FeatherIcons.pause,
      'color': 0xFFffd43b,
      'description': 'Negocio temporalmente detenido'
    },
    {
      'key': 'completed',
      'label': 'Finalizado',
      'icon': FeatherIcons.checkCircle,
      'color': 0xFF4dabf7,
      'description': 'Negocio completado exitosamente'
    },
  ];

  @override
  void initState() {
    super.initState();
    _businessStatus = widget.business.status ?? 'active';
    _initializeBoxes();
  }

  @override
  void dispose() {
    amountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _initializeBoxes() async {
    transactionBox = Hive.box<Transaction>('transactions');
    goalBox = Hive.box<Goal>('goals');
    _loadData();
  }

  void _loadData() {
    if (transactionBox != null && goalBox != null) {
      setState(() {
        // Cargar transacciones del negocio
        transactions = transactionBox!.values
            .where((t) => t.businessId == widget.business.id)
            .toList();

        // Cargar metas relacionadas con este negocio
        relatedGoals = goalBox!.values.where((goal) {
          if (goal.businesses == null || goal.businesses!.isEmpty) return false;
          // Las businesses siempre son de tipo BusinessGoal
          return goal.businesses!
              .any((b) => b.businessId == widget.business.id);
        }).toList();
      });
    }
  }

  String formatCurrency(double amount) {
    final formatter =
        NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 2);
    return formatter.format(amount);
  }

  // Calcular total disponible de todos los ingresos globalmente
  double _calculateTotalAvailable() {
    if (transactionBox == null) return 0.0;

    double income = 0.0;
    double transfers = 0.0;

    for (var transaction in transactionBox!.values) {
      if (transaction.type == 'income') {
        income += transaction.amount;
      } else if (transaction.businessId == 'GLOBAL_TRANSFER' &&
          transaction.type == 'expense') {
        // Restar las transferencias usadas
        transfers += transaction.amount;
      }
    }
    return income - transfers;
  }

  final List<Map<String, dynamic>> transactionTypes = [
    {
      'key': 'income',
      'label': 'Ingreso',
      'icon': FeatherIcons.trendingUp,
      'color': 0xFF51cf66
    },
    {
      'key': 'expense',
      'label': 'Egreso',
      'icon': FeatherIcons.trendingDown,
      'color': 0xFFff6b6b
    },
  ];

  void _handleAddTransaction() {
    if (amountController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty) {
      SnackBarHelper.showError(context, 'Campos incompletos',
          subtitle: 'Por favor completa todos los campos requeridos');
      return;
    }

    final numericAmount = double.tryParse(amountController.text);
    if (numericAmount == null || numericAmount <= 0) {
      SnackBarHelper.showError(context, 'Monto inválido',
          subtitle: 'Por favor ingresa un monto válido mayor a cero');
      return;
    }

    // Validar fondos disponibles si está habilitado y es un gasto
    if (useAvailableFunds && selectedType == 'expense') {
      double totalAvailable = _calculateTotalAvailable();
      if (numericAmount > totalAvailable) {
        SnackBarHelper.showError(context, 'Fondos insuficientes',
            subtitle:
                'Solo tienes ${formatCurrency(totalAvailable)} disponible');
        return;
      }
    }

    // Crear la transacción principal
    final newTransaction = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: numericAmount,
      description: descriptionController.text.trim(),
      type: selectedType,
      businessId: widget.business.id,
      date: DateTime.now().toIso8601String(),
    );

    transactionBox?.add(newTransaction);

    // Si se usaron fondos disponibles para un gasto, crear transacción de transferencia
    if (useAvailableFunds && selectedType == 'expense') {
      final transferTransaction = Transaction(
        id: '${DateTime.now().millisecondsSinceEpoch + 1}',
        amount: numericAmount,
        description:
            'Transferencia a ${widget.business.name}: ${descriptionController.text.trim()}',
        type: 'expense',
        businessId:
            'GLOBAL_TRANSFER', // ID especial para transferencias globales
        date: DateTime.now().toIso8601String(),
      );

      transactionBox?.add(transferTransaction);
    }

    // Reset form BUT keep the selected type for easier consecutive entries
    amountController.clear();
    descriptionController.clear();
    useAvailableFunds = false; // Reset checkbox
    // DON'T reset selectedType - let user add multiple of same type freely

    setState(() {
      isModalVisible = false;
    });

    _loadData();

    // Show success message
    SnackBarHelper.showTransaction(context, selectedType,
        '${selectedType == 'income' ? 'Ingreso' : 'Egreso'} agregado',
        subtitle:
            '${formatCurrency(numericAmount)} - ${descriptionController.text.trim()}');
  }

  void _deleteTransaction(Transaction transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232140),
        title: const Text('Eliminar Transacción',
            style: TextStyle(color: Colors.white)),
        content: const Text(
          '¿Estás seguro de que quieres eliminar esta transacción?',
          style: TextStyle(color: Color(0xFFB6A7FF)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar',
                style: TextStyle(color: Color(0xFFB6A7FF))),
          ),
          TextButton(
            onPressed: () {
              final key = transactionBox?.keys.firstWhere(
                (k) => transactionBox?.get(k)?.id == transaction.id,
                orElse: () => null,
              );
              if (key != null) {
                transactionBox?.delete(key);
                _loadData();
              }
              Navigator.pop(context);
            },
            child: const Text('Eliminar',
                style: TextStyle(color: Color(0xFFff6b6b))),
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

  // Cambiar estado del negocio
  void _changeBusinessStatus(String newStatus) async {
    try {
      // Use DataService to update status and notify all listeners
      await DataService.instance
          .updateBusinessStatus(widget.business, newStatus);

      setState(() {
        _businessStatus = newStatus;
        isStatusModalVisible = false;
      });

      // Show success message
      SnackBarHelper.showBusinessStatusChange(
          context, widget.business.name, newStatus);
    } catch (e) {
      SnackBarHelper.showError(context, 'Error al cambiar estado',
          subtitle: 'No se pudo actualizar el estado del negocio');
    }
  }

  Map<String, dynamic> get currentStatusData {
    return businessStatuses.firstWhere(
      (status) => status['key'] == businessStatus,
      orElse: () => businessStatuses[0],
    );
  }

  // Editar transacción
  void _editTransaction(Transaction transaction) {
    setState(() {
      isEditMode = true;
      editingTransaction = transaction;
      amountController.text = transaction.amount.toString();
      descriptionController.text = transaction.description;
      selectedType = transaction.type;
      isModalVisible = true;
    });
  }

  // Cancelar edición
  void _cancelEdit() {
    setState(() {
      isEditMode = false;
      editingTransaction = null;
      amountController.clear();
      descriptionController.clear();
      selectedType = 'income';
      useAvailableFunds = false;
      isModalVisible = false;
    });
  }

  // Actualizar transacción
  void _updateTransaction() async {
    if (editingTransaction == null) return;

    if (amountController.text.isEmpty || descriptionController.text.isEmpty) {
      SnackBarHelper.showError(context, 'Campos incompletos',
          subtitle: 'Por favor completa todos los campos');
      return;
    }

    double amount = double.tryParse(amountController.text) ?? 0;
    if (amount <= 0) {
      SnackBarHelper.showError(context, 'Monto inválido',
          subtitle: 'El monto debe ser mayor a 0');
      return;
    }

    try {
      editingTransaction!.amount = amount;
      editingTransaction!.description = descriptionController.text.trim();
      editingTransaction!.type = selectedType;

      await editingTransaction!.save();

      setState(() {
        _loadData();
        _cancelEdit();
      });

      SnackBarHelper.showTransaction(
        context,
        widget.business.name,
        'Transacción actualizada: ${selectedType == 'income' ? 'Ingreso' : 'Gasto'} de ${formatCurrency(amount)}',
      );
    } catch (e) {
      SnackBarHelper.showError(context, 'Error al actualizar',
          subtitle: 'No se pudo actualizar la transacción');
    }
  }

  String get businessDuration {
    final startDate = widget.business.startDate;
    final endDate = widget.business.endDate ?? DateTime.now().toIso8601String();

    if (startDate == null) return 'No iniciado';

    final start = DateTime.parse(startDate);
    final end = DateTime.parse(endDate);
    final duration = end.difference(start);

    if (duration.inDays > 0) {
      return '${duration.inDays} días';
    } else if (duration.inHours > 0) {
      return '${duration.inHours} horas';
    } else {
      return '${duration.inMinutes} minutos';
    }
  }

  Map<String, dynamic> _getBusinessType() {
    final businessTypes = [
      {'key': 'retail', 'label': 'Retail', 'icon': 'storefront'},
      {'key': 'food', 'label': 'Comida', 'icon': 'food'},
      {'key': 'tech', 'label': 'Tecnología', 'icon': 'laptop'},
      {'key': 'health', 'label': 'Salud', 'icon': 'heart-pulse'},
      {'key': 'education', 'label': 'Educación', 'icon': 'school'},
      {'key': 'finance', 'label': 'Finanzas', 'icon': 'bank'},
      {'key': 'transport', 'label': 'Transporte', 'icon': 'car'},
      {
        'key': 'entertainment',
        'label': 'Entretenimiento',
        'icon': 'music-note'
      },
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
      case 'storefront':
        return FeatherIcons.shoppingBag;
      case 'food':
        return FeatherIcons.coffee;
      case 'laptop':
        return FeatherIcons.monitor;
      case 'heart-pulse':
        return FeatherIcons.heart;
      case 'school':
        return FeatherIcons.bookOpen;
      case 'bank':
        return FeatherIcons.dollarSign;
      case 'car':
        return FeatherIcons.truck;
      case 'music-note':
        return FeatherIcons.music;
      case 'handshake':
        return FeatherIcons.users;
      case 'briefcase':
        return FeatherIcons.briefcase;
      // Additional icons for compatibility
      case 'shopping-bag':
        return FeatherIcons.shoppingBag;
      case 'coffee':
        return FeatherIcons.coffee;
      case 'tool':
        return FeatherIcons.settings; // Use 'settings' instead of 'wrench'
      case 'smartphone':
        return FeatherIcons.smartphone;
      case 'heart':
        return FeatherIcons.heart;
      case 'book':
        return FeatherIcons.book;
      case 'dollar-sign':
        return FeatherIcons.dollarSign;
      case 'home':
        return FeatherIcons.home;
      case 'truck':
        return FeatherIcons.truck;
      case 'leaf':
        return FeatherIcons.circle; // Use 'circle' instead of 'aperture'
      case 'settings':
        return FeatherIcons.settings;
      case 'users':
        return FeatherIcons.users;
      default:
        return FeatherIcons.briefcase;
    }
  }

  @override
  Widget build(BuildContext context) {
    final businessColor = Color(int.parse(
            (widget.business.color ?? '#51cf66').substring(1, 7),
            radix: 16) +
        0xFF000000);

    return Scaffold(
      backgroundColor: const Color(0xFF19182A),
      body: Stack(
        children: [
          SafeArea(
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
                          child: const Icon(FeatherIcons.arrowLeft,
                              color: Colors.white, size: 24),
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
                                _getBusinessIconData(
                                    _getBusinessType()['icon']),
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
                      Row(
                        children: [
                          // Status button
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isStatusModalVisible = true;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Color(currentStatusData['color'])
                                    .withOpacity(0.2),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Color(currentStatusData['color']),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    currentStatusData['icon'],
                                    color: Color(currentStatusData['color']),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    currentStatusData['label'],
                                    style: TextStyle(
                                      color: Color(currentStatusData['color']),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Add transaction button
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
                              child: const Icon(FeatherIcons.plus,
                                  color: Colors.white, size: 24),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Description
                        if (widget.business.description?.isNotEmpty ==
                            true) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            margin: const EdgeInsets.only(bottom: 20),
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
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  widget.business.description!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFFcccccc),
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        // Business Info
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF232140),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Información del Negocio',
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              currentStatusData['icon'],
                                              color: Color(
                                                  currentStatusData['color']),
                                              size: 16,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              'Estado: ${currentStatusData['label']}',
                                              style: TextStyle(
                                                color: Color(
                                                    currentStatusData['color']),
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            const Icon(FeatherIcons.clock,
                                                color: Color(0xFFB6A7FF),
                                                size: 16),
                                            const SizedBox(width: 8),
                                            Text(
                                              'Duración: $businessDuration',
                                              style: const TextStyle(
                                                color: Color(0xFFB6A7FF),
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (widget.business.startDate !=
                                            null) ...[
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              const Icon(FeatherIcons.calendar,
                                                  color: Color(0xFFB6A7FF),
                                                  size: 16),
                                              const SizedBox(width: 8),
                                              Text(
                                                'Inicio: ${DateFormat('dd/MM/yyyy').format(DateTime.parse(widget.business.startDate!))}',
                                                style: const TextStyle(
                                                  color: Color(0xFFB6A7FF),
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                        if (widget.business.endDate !=
                                            null) ...[
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              const Icon(
                                                  FeatherIcons.checkCircle,
                                                  color: Color(0xFF4dabf7),
                                                  size: 16),
                                              const SizedBox(width: 8),
                                              Text(
                                                'Finalizado: ${DateFormat('dd/MM/yyyy').format(DateTime.parse(widget.business.endDate!))}',
                                                style: const TextStyle(
                                                  color: Color(0xFF4dabf7),
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Estadísticas
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF232140),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Estadísticas Financieras',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1B2E),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        const Text(
                                          '💰 ',
                                          style: TextStyle(fontSize: 13),
                                        ),
                                        const Text(
                                          'Ingresos: ',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          NumberFormat.currency(
                                                  locale: 'es_CO',
                                                  symbol: '\$',
                                                  decimalDigits: 2)
                                              .format(totalExpenses),
                                          style: const TextStyle(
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
                                          '💸 ',
                                          style: TextStyle(fontSize: 13),
                                        ),
                                        const Text(
                                          'Egresos: ',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          NumberFormat.currency(
                                                  locale: 'es_CO',
                                                  symbol: '\$',
                                                  decimalDigits: 2)
                                              .format(totalExpenses),
                                          style: const TextStyle(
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
                                          NumberFormat.currency(
                                                  locale: 'es_CO',
                                                  symbol: '\$',
                                                  decimalDigits: 2)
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

                              // Metas relacionadas
                              if (relatedGoals.isNotEmpty) ...[
                                const SizedBox(height: 16),
                                const Text(
                                  'Metas asociadas',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFB6A7FF),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                ...relatedGoals.map((goal) {
                                  double contributionAmount = 0;
                                  double progressPercentage = 0;
                                  double? percentage;

                                  // Las businesses siempre son de tipo BusinessGoal
                                  final businessInGoal =
                                      goal.businesses!.firstWhere(
                                    (b) => b.businessId == widget.business.id,
                                  );

                                  percentage = businessInGoal.percentage;
                                  contributionAmount =
                                      (totalIncome * percentage / 100)
                                          .roundToDouble();
                                  progressPercentage = (contributionAmount /
                                          goal.targetAmount *
                                          100)
                                      .clamp(0.0, 100.0);

                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1A1B2E),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(goal.title,
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white,
                                                      )),
                                                  Text(
                                                      'Aporte: ${percentage.toStringAsFixed(1)}%',
                                                      style: const TextStyle(
                                                          fontSize: 13,
                                                          color: Color(
                                                              0xFFcccccc))),
                                                  if (goal.description != null)
                                                    Text(goal.description!,
                                                        style: const TextStyle(
                                                            fontSize: 13,
                                                            color: Color(
                                                                0xFFcccccc))),
                                                ],
                                              ),
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  NumberFormat.currency(
                                                          locale: 'es_CO',
                                                          symbol: '\$',
                                                          decimalDigits: 2)
                                                      .format(
                                                          contributionAmount),
                                                  style: const TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                Text(
                                                    '${progressPercentage.toStringAsFixed(1)}%',
                                                    style: const TextStyle(
                                                        fontSize: 13,
                                                        color:
                                                            Color(0xFFcccccc))),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        LinearProgressIndicator(
                                          value: progressPercentage / 100,
                                          backgroundColor:
                                              const Color(0xFF333333),
                                          valueColor:
                                              const AlwaysStoppedAnimation<
                                                  Color>(Color(0xFF51cf66)),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ],
                            ],
                          ),
                        ),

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
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 40),
                                  child: const Column(
                                    children: [
                                      Icon(FeatherIcons.dollarSign,
                                          size: 48, color: Color(0xFF444444)),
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
                                  txs.sort((a, b) => DateTime.parse(b.date)
                                      .compareTo(DateTime.parse(a.date)));
                                  return txs
                                      .take(10)
                                      .map((transaction) => Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: const BoxDecoration(
                                              border: Border(
                                                  bottom: BorderSide(
                                                      color: Color(0xFF333333),
                                                      width: 1)),
                                            ),
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 32,
                                                  height: 32,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white
                                                        .withOpacity(0.05),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: Icon(
                                                    transaction.type == 'income'
                                                        ? FeatherIcons
                                                            .trendingUp
                                                        : FeatherIcons
                                                            .trendingDown,
                                                    size: 16,
                                                    color: transaction.type ==
                                                            'income'
                                                        ? const Color(
                                                            0xFF51cf66)
                                                        : const Color(
                                                            0xFFff6b6b),
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        transaction.description,
                                                        style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 2),
                                                      Text(
                                                        DateFormat('dd/MM/yyyy')
                                                            .format(
                                                                DateTime.parse(
                                                                    transaction
                                                                        .date)),
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          color:
                                                              Color(0xFF666666),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      '${transaction.type == 'income' ? '+' : '-'}${NumberFormat.currency(locale: 'es_CO', symbol: '\$', decimalDigits: 2).format(transaction.amount)}',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            transaction.type ==
                                                                    'income'
                                                                ? const Color(
                                                                    0xFF51cf66)
                                                                : const Color(
                                                                    0xFFff6b6b),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () =>
                                                              _editTransaction(
                                                                  transaction),
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(4),
                                                            child: const Icon(
                                                                FeatherIcons
                                                                    .edit3,
                                                                size: 14,
                                                                color: Color(
                                                                    0xFF4ECDC4)),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 8),
                                                        GestureDetector(
                                                          onTap: () =>
                                                              _deleteTransaction(
                                                                  transaction),
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(4),
                                                            child: const Icon(
                                                                FeatherIcons
                                                                    .trash2,
                                                                size: 14,
                                                                color: Color(
                                                                    0xFF666666)),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ))
                                      .toList();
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
                            Text(
                              isEditMode
                                  ? 'Editar Transacción'
                                  : 'Nueva Transacción',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _cancelEdit();
                                });
                              },
                              child: const Icon(FeatherIcons.x,
                                  size: 24, color: Colors.white),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Tipo de transacción
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1B2E),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: transactionTypes.map((type) {
                              final isSelected = selectedType == type['key'];
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedType = type['key'];
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Color(type['color'])
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          type['icon'],
                                          size: 16,
                                          color: isSelected
                                              ? Colors.white
                                              : Color(type['color']),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          type['label'],
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: isSelected
                                                ? Colors.white
                                                : Color(type['color']),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Campo de monto
                        TextField(
                          controller: amountController,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Monto',
                            labelStyle: TextStyle(color: Color(0xFFB6A7FF)),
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

                        // Campo de descripción
                        TextField(
                          controller: descriptionController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Descripción',
                            labelStyle: TextStyle(color: Color(0xFFB6A7FF)),
                            filled: true,
                            fillColor: Color(0xFF1A1B2E),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        // Solo mostrar opción de usar fondos para gastos y si no estamos editando
                        if (selectedType == 'expense' && !isEditMode) ...[
                          const SizedBox(height: 16),

                          // Checkbox para usar fondos disponibles
                          Row(
                            children: [
                              Checkbox(
                                value: useAvailableFunds,
                                onChanged: (value) {
                                  setState(() {
                                    useAvailableFunds = value ?? false;
                                  });
                                },
                                activeColor: const Color(0xFF51cf66),
                                checkColor: Colors.white,
                              ),
                              const Expanded(
                                child: Text(
                                  'Usar dinero del total generado',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Mostrar total disponible si está habilitado
                          if (useAvailableFunds) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1B2E).withOpacity(0.7),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: const Color(0xFF51cf66)
                                        .withOpacity(0.3)),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Total disponible:',
                                    style: TextStyle(
                                      color: Color(0xFFB6A7FF),
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    formatCurrency(_calculateTotalAvailable()),
                                    style: const TextStyle(
                                      color: Color(0xFF51cf66),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],

                        const SizedBox(height: 20),

                        // Botón de agregar/actualizar
                        GestureDetector(
                          onTap: (amountController.text.trim().isNotEmpty &&
                                  descriptionController.text.trim().isNotEmpty)
                              ? (isEditMode
                                  ? _updateTransaction
                                  : _handleAddTransaction)
                              : null,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              color: (amountController.text.trim().isNotEmpty &&
                                      descriptionController.text
                                          .trim()
                                          .isNotEmpty)
                                  ? const Color(0xFF51cf66)
                                  : const Color(0xFF333333),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              isEditMode
                                  ? 'Actualizar Transacción'
                                  : 'Agregar Transacción',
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
            ),

          // Modal para cambiar estado del negocio
          if (isStatusModalVisible)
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
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Handle
                        Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),

                        // Title
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            children: [
                              Text(
                                'Cambiar Estado del Negocio',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Status options
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: businessStatuses.map((status) {
                              final isSelected =
                                  businessStatus == status['key'];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () =>
                                        _changeBusinessStatus(status['key']),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Color(status['color'])
                                                .withOpacity(0.2)
                                            : const Color(0xFF19182A),
                                        borderRadius: BorderRadius.circular(12),
                                        border: isSelected
                                            ? Border.all(
                                                color: Color(status['color']),
                                                width: 2)
                                            : Border.all(
                                                color: Colors.white
                                                    .withOpacity(0.1)),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: Color(status['color'])
                                                  .withOpacity(0.2),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Icon(
                                              status['icon'],
                                              color: Color(status['color']),
                                              size: 20,
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  status['label'],
                                                  style: TextStyle(
                                                    color: isSelected
                                                        ? Colors.white
                                                        : const Color(
                                                            0xFFB6A7FF),
                                                    fontWeight: isSelected
                                                        ? FontWeight.bold
                                                        : FontWeight.normal,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  status['description'],
                                                  style: TextStyle(
                                                    color: isSelected
                                                        ? Colors.white
                                                            .withOpacity(0.8)
                                                        : const Color(
                                                            0xFF666666),
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (isSelected)
                                            Icon(
                                              FeatherIcons.check,
                                              color: Color(status['color']),
                                              size: 20,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        // Cancel button
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: SizedBox(
                            width: double.infinity,
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  isStatusModalVisible = false;
                                });
                              },
                              style: TextButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                backgroundColor: const Color(0xFF19182A),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Cancelar',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFB6A7FF),
                                ),
                              ),
                            ),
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
    );
  }
}
