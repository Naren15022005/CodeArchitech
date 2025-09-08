import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/transaction.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../services/data_service.dart';
import '../utils/snackbar_helper.dart';
import 'business_detail_screen.dart';
import 'package:intl/intl.dart';

class BusinessesScreen extends StatefulWidget {
  const BusinessesScreen({Key? key}) : super(key: key);

  @override
  State<BusinessesScreen> createState() => _BusinessesScreenState();
}

class _BusinessesScreenState extends State<BusinessesScreen> {
  Box<Business>? businessBox;
  Box<Transaction>? transactionBox;
  bool isAddingBusiness = false;
  Business? editingBusiness;

  // Form fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController initialInvestmentController =
      TextEditingController();
  String selectedType = 'retail';
  String selectedColor = '#51cf66';
  bool useAvailableFunds = false;

  @override
  void initState() {
    super.initState();
    businessBox = Hive.box<Business>('businesses');
    transactionBox = Hive.box<Transaction>('transactions');
    // Listen to DataService changes
    DataService.instance.addListener(_onDataChanged);
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    initialInvestmentController.dispose();
    // Remove listener to prevent memory leaks
    DataService.instance.removeListener(_onDataChanged);
    super.dispose();
  }

  void _onDataChanged() {
    if (mounted) {
      setState(() {
        // Refresh the UI when data changes
        businessBox = Hive.box<Business>('businesses');
      });
    }
  }

  // Calcular total disponible de todos los ingresos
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

  // Formatear moneda
  String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  final List<Map<String, dynamic>> businessTypes = [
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

  final List<String> colorPalette = [
    '#51cf66',
    '#ff6b6b',
    '#4dabf7',
    '#ffd43b',
    '#9775fa',
    '#ff8cc8',
    '#20c997',
    '#fd7e14',
    '#868e96',
    '#fa5252',
    '#7c4dff',
    '#00bcd4',
    '#4caf50',
    '#ff9800',
    '#e91e63',
  ];

  void handleAddBusiness() async {
    if (nameController.text.trim().isEmpty) {
      SnackBarHelper.showError(context, 'Nombre requerido',
          subtitle: 'Por favor ingresa un nombre para el negocio');
      return;
    }

    // Validar inversión inicial si se está usando fondos disponibles
    double initialInvestment = 0.0;
    if (useAvailableFunds &&
        initialInvestmentController.text.trim().isNotEmpty) {
      try {
        initialInvestment =
            double.parse(initialInvestmentController.text.trim());
        double totalAvailable = _calculateTotalAvailable();

        if (initialInvestment > totalAvailable) {
          SnackBarHelper.showError(context, 'Monto insuficiente',
              subtitle:
                  'Solo tienes ${formatCurrency(totalAvailable)} disponible');
          return;
        }

        if (initialInvestment <= 0) {
          SnackBarHelper.showError(context, 'Monto inválido',
              subtitle: 'El monto debe ser mayor a 0');
          return;
        }
      } catch (e) {
        SnackBarHelper.showError(context, 'Monto inválido',
            subtitle: 'Por favor ingresa un número válido');
        return;
      }
    }

    Business business;

    if (editingBusiness != null) {
      // Actualizar negocio existente
      business = editingBusiness!;
      business.name = nameController.text.trim();
      business.description = descriptionController.text.trim();
      business.type = selectedType;
      business.color = selectedColor;
      setState(() {
        editingBusiness = null;
      });
    } else {
      // Crear nuevo negocio
      business = Business(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        type: selectedType,
        color: selectedColor,
        createdAt: DateTime.now().toIso8601String(),
      );
    }

    // Guardar usando DataService para persistencia automática
    await DataService.instance.saveBusiness(business);

    // Si es un nuevo negocio y se usó inversión inicial, crear transacciones
    if (editingBusiness == null && useAvailableFunds && initialInvestment > 0) {
      // Transacción del negocio (gasto)
      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        businessId: business.id,
        amount: initialInvestment,
        type: 'expense',
        description: 'Inversión inicial del negocio',
        date: DateTime.now().toIso8601String(),
      );

      // Transacción de transferencia global (resta del total disponible)
      final transferTransaction = Transaction(
        id: '${DateTime.now().millisecondsSinceEpoch + 1}',
        businessId: 'GLOBAL_TRANSFER',
        amount: initialInvestment,
        type: 'expense',
        description: 'Transferencia para inversión inicial en ${business.name}',
        date: DateTime.now().toIso8601String(),
      );

      await DataService.instance.saveTransaction(transaction);
      await DataService.instance.saveTransaction(transferTransaction);
    }

    // Mostrar mensaje de éxito
    if (editingBusiness != null) {
      SnackBarHelper.showSuccess(context, 'Negocio actualizado',
          subtitle: business.name);
    } else {
      SnackBarHelper.showSuccess(context, 'Negocio creado exitosamente',
          subtitle: business.name);
    }

    resetForm();
    setState(() {
      isAddingBusiness = false;
    });
  }

  void resetForm() {
    nameController.clear();
    descriptionController.clear();
    initialInvestmentController.clear();
    selectedType = 'retail';
    selectedColor = '#51cf66';
    useAvailableFunds = false;
  }

  void editBusiness(Business business) {
    setState(() {
      editingBusiness = business;
      nameController.text = business.name;
      descriptionController.text = business.description ?? '';
      selectedType = business.type ?? 'retail';
      selectedColor = business.color ?? '#51cf66';
      isAddingBusiness = true;
    });
  }

  void cancelEdit() {
    setState(() {
      editingBusiness = null;
      isAddingBusiness = false;
    });
    resetForm();
  }

  void deleteBusiness(Business business) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF232140),
        title: const Text('Eliminar Negocio',
            style: TextStyle(color: Colors.white)),
        content: Text(
          '¿Estás seguro de que quieres eliminar "${business.name}"?',
          style: const TextStyle(color: Color(0xFFB6A7FF)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar',
                style: TextStyle(color: Color(0xFF666666))),
          ),
          TextButton(
            onPressed: () async {
              // Guardar el nombre antes de eliminar
              String businessName = business.name;

              // Usar DataService para eliminar con persistencia automática
              await DataService.instance.deleteBusiness(business);
              setState(() {});
              Navigator.pop(context);

              // Mostrar mensaje de éxito
              SnackBarHelper.showInfo(context, 'Negocio eliminado',
                  subtitle: businessName);
            },
            child: const Text('Eliminar',
                style: TextStyle(color: Color(0xFFff6b6b))),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> getBusinessType(String? type) {
    return businessTypes.firstWhere(
      (t) => t['key'] == type,
      orElse: () => businessTypes[0],
    );
  }

  IconData getBusinessIconData(String iconName) {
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
      default:
        return FeatherIcons.briefcase;
    }
  }

  void showColorPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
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
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                border: Border(
                    bottom: BorderSide(color: Color(0xFF333333), width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Elige un Color',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(FeatherIcons.x,
                        size: 24, color: Colors.white),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: colorPalette.map((color) {
                  final isSelected = selectedColor == color;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = color;
                      });
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Color(
                            int.parse(color.substring(1, 7), radix: 16) +
                                0xFF000000),
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(color: Colors.white, width: 3)
                            : null,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.22),
                            offset: const Offset(0, 1),
                            blurRadius: 2.22,
                          ),
                        ],
                      ),
                      child: isSelected
                          ? const Icon(FeatherIcons.check,
                              color: Colors.white, size: 20)
                          : null,
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void showTypePicker() {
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
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                border: Border(
                    bottom: BorderSide(color: Color(0xFF333333), width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Tipo de Negocio',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(FeatherIcons.x,
                        size: 24, color: Colors.white),
                  ),
                ],
              ),
            ),
            Flexible(
              child: GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: businessTypes.length,
                itemBuilder: (context, index) {
                  final type = businessTypes[index];
                  final isSelected = selectedType == type['key'];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedType = type['key'];
                      });
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1B2E),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF51cf66)
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Color(int.parse(
                                          selectedColor.substring(1, 7),
                                          radix: 16) +
                                      0xFF000000)
                                  : const Color(0xFF444444),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Icon(
                              getBusinessIconData(type['icon']),
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            type['label'],
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? const Color(0xFF51cf66)
                                  : const Color(0xFFB6A7FF),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final businesses = DataService.instance.getAllBusinesses();
    final selectedTypeData = getBusinessType(selectedType);

    return Scaffold(
      backgroundColor: const Color(0xFF19182A),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF51cf66).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(FeatherIcons.briefcase,
                            color: Color(0xFF51cf66), size: 24),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Mis Negocios',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${businesses.length} ${businesses.length == 1 ? 'negocio' : 'negocios'}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFFB6A7FF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isAddingBusiness = !isAddingBusiness;
                          });
                          if (!isAddingBusiness) cancelEdit();
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFF51cf66),
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    const Color(0xFF51cf66).withOpacity(0.25),
                                offset: const Offset(0, 2),
                                blurRadius: 3.84,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Icon(
                            isAddingBusiness
                                ? FeatherIcons.x
                                : FeatherIcons.plus,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Form Card
                    if (isAddingBusiness) ...[
                      Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.all(24),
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
                              editingBusiness != null
                                  ? 'Editar Negocio'
                                  : 'Nuevo Negocio',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),

                            // Name field
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Nombre del negocio',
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
                                    border: Border.all(
                                        color: const Color(0xFF333333)),
                                  ),
                                  child: TextField(
                                    controller: nameController,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 16),
                                    decoration: const InputDecoration(
                                      hintText: 'Ingresa el nombre...',
                                      hintStyle:
                                          TextStyle(color: Color(0xFF666666)),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.all(16),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),

                            // Description field
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Descripción (opcional)',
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
                                    border: Border.all(
                                        color: const Color(0xFF333333)),
                                  ),
                                  child: TextField(
                                    controller: descriptionController,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 16),
                                    maxLines: 3,
                                    decoration: const InputDecoration(
                                      hintText: 'Describe tu negocio...',
                                      hintStyle:
                                          TextStyle(color: Color(0xFF666666)),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.all(16),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),

                            // Type selector
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Tipo de negocio',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFB6A7FF),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                GestureDetector(
                                  onTap: showTypePicker,
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1A1B2E),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: const Color(0xFF333333)),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: Color(int.parse(
                                                    selectedColor.substring(
                                                        1, 7),
                                                    radix: 16) +
                                                0xFF000000),
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          child: Icon(
                                            getBusinessIconData(
                                                selectedTypeData['icon']),
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            selectedTypeData['label'],
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 16),
                                          ),
                                        ),
                                        const Icon(FeatherIcons.chevronDown,
                                            color: Color(0xFF666666), size: 20),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),

                            // Color selector
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Color',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFB6A7FF),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                GestureDetector(
                                  onTap: showColorPicker,
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1A1B2E),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: const Color(0xFF333333)),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            color: Color(int.parse(
                                                    selectedColor.substring(
                                                        1, 7),
                                                    radix: 16) +
                                                0xFF000000),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        const Expanded(
                                          child: Text(
                                            'Color del negocio',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16),
                                          ),
                                        ),
                                        const Icon(FeatherIcons.chevronDown,
                                            color: Color(0xFF666666), size: 20),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Solo mostrar inversión inicial para nuevos negocios
                            if (editingBusiness == null) ...[
                              const SizedBox(height: 20),

                              // Checkbox para usar fondos disponibles
                              Row(
                                children: [
                                  Checkbox(
                                    value: useAvailableFunds,
                                    onChanged: (value) {
                                      setState(() {
                                        useAvailableFunds = value ?? false;
                                        if (!useAvailableFunds) {
                                          initialInvestmentController.clear();
                                        }
                                      });
                                    },
                                    activeColor: const Color(0xFF51cf66),
                                    checkColor: Colors.white,
                                  ),
                                  const Expanded(
                                    child: Text(
                                      'Usar dinero del total generado como inversión inicial',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // Campo de inversión inicial (solo si está habilitado)
                              if (useAvailableFunds) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A1B2E)
                                        .withOpacity(0.7),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: const Color(0xFF51cf66)
                                            .withOpacity(0.3)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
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
                                            formatCurrency(
                                                _calculateTotalAvailable()),
                                            style: const TextStyle(
                                              color: Color(0xFF51cf66),
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      TextField(
                                        controller: initialInvestmentController,
                                        keyboardType: const TextInputType
                                            .numberWithOptions(decimal: true),
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 16),
                                        decoration: const InputDecoration(
                                          hintText:
                                              'Monto de inversión inicial',
                                          hintStyle: TextStyle(
                                              color: Color(0xFF666666)),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8)),
                                            borderSide: BorderSide(
                                                color: Color(0xFF333333)),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8)),
                                            borderSide: BorderSide(
                                                color: Color(0xFF333333)),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8)),
                                            borderSide: BorderSide(
                                                color: Color(0xFF51cf66)),
                                          ),
                                          contentPadding: EdgeInsets.all(12),
                                          filled: true,
                                          fillColor: Color(0xFF232140),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],

                            const SizedBox(height: 32),

                            // Action buttons
                            Row(
                              children: [
                                if (editingBusiness != null) ...[
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: cancelEdit,
                                      child: Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF666666),
                                          borderRadius:
                                              BorderRadius.circular(12),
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
                                ],
                                Expanded(
                                  flex: editingBusiness != null ? 2 : 1,
                                  child: GestureDetector(
                                    onTap: nameController.text.trim().isNotEmpty
                                        ? handleAddBusiness
                                        : null,
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: nameController.text
                                                .trim()
                                                .isNotEmpty
                                            ? const Color(0xFF51cf66)
                                            : const Color(0xFF444444),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Center(
                                        child: Text(
                                          editingBusiness != null
                                              ? 'Guardar Cambios'
                                              : 'Crear Negocio',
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
                    ],

                    // Business List
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          if (businesses.isEmpty && !isAddingBusiness) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 80, horizontal: 40),
                              child: Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 24),
                                    child: const Icon(FeatherIcons.briefcase,
                                        size: 64, color: Color(0xFF444444)),
                                  ),
                                  const Text(
                                    'No tienes negocios aún',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF666666),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Crea tu primer negocio para comenzar a gestionar tus metas empresariales',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF444444),
                                      height: 1.5,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 32),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isAddingBusiness = true;
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 24, vertical: 12),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF51cf66),
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(FeatherIcons.plus,
                                              size: 16, color: Colors.white),
                                          SizedBox(width: 8),
                                          Text(
                                            'Crear Negocio',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],

                          // Business cards
                          ...businesses.map((business) {
                            final typeData = getBusinessType(business.type);
                            final businessColor = Color(int.parse(
                                    (business.color ?? '#51cf66')
                                        .substring(1, 7),
                                    radix: 16) +
                                0xFF000000);

                            return Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          BusinessDetailScreen(
                                              business: business),
                                    ),
                                  );
                                },
                                child: Container(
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
                                      // Business header
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                width: 52,
                                                height: 52,
                                                decoration: BoxDecoration(
                                                  color: businessColor,
                                                  borderRadius:
                                                      BorderRadius.circular(26),
                                                ),
                                                child: Icon(
                                                  getBusinessIconData(
                                                      typeData['icon']),
                                                  color: Colors.white,
                                                  size: 24,
                                                ),
                                              ),
                                              const SizedBox(width: 16),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    business.name,
                                                    style: const TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    typeData['label'],
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      color: Color(0xFF51cf66),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  if (business.description
                                                          ?.isNotEmpty ==
                                                      true) ...[
                                                    const SizedBox(height: 6),
                                                    SizedBox(
                                                      width: 150,
                                                      child: Text(
                                                        business.description!,
                                                        style: const TextStyle(
                                                          fontSize: 14,
                                                          color:
                                                              Color(0xFFB6A7FF),
                                                          height: 1.4,
                                                        ),
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ],
                                          ),
                                          const Spacer(),
                                          Row(
                                            children: [
                                              GestureDetector(
                                                onTap: () =>
                                                    editBusiness(business),
                                                child: Container(
                                                  width: 40,
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFF51cf66)
                                                            .withOpacity(0.1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: const Icon(
                                                      FeatherIcons.edit2,
                                                      color: Color(0xFF51cf66),
                                                      size: 16),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              GestureDetector(
                                                onTap: () =>
                                                    deleteBusiness(business),
                                                child: Container(
                                                  width: 40,
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFFff6b6b)
                                                            .withOpacity(0.1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: const Icon(
                                                      FeatherIcons.trash2,
                                                      color: Color(0xFFff6b6b),
                                                      size: 16),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      // Business footer
                                      const SizedBox(height: 16),
                                      Container(
                                        decoration: const BoxDecoration(
                                          border: Border(
                                              top: BorderSide(
                                                  color: Color(0xFF333333),
                                                  width: 1)),
                                        ),
                                        padding: const EdgeInsets.only(top: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                const Icon(
                                                    FeatherIcons.calendar,
                                                    size: 12,
                                                    color: Color(0xFF666666)),
                                                const SizedBox(width: 6),
                                                Text(
                                                  business.createdAt != null
                                                      ? DateTime.parse(business
                                                              .createdAt!)
                                                          .toLocal()
                                                          .toString()
                                                          .split(' ')[0]
                                                      : 'N/A',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF666666),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Container(
                                                  width: 8,
                                                  height: 8,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFF51cf66),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                                const Text(
                                                  'Activo',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF51cf66),
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),

                          const SizedBox(height: 40),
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
    );
  }
}
