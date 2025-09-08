import 'package:flutter/widgets.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/goal.dart';
import '../models/transaction.dart';

class DataService extends ChangeNotifier {
  static DataService? _instance;
  static DataService get instance => _instance ??= DataService._();

  DataService._();

  Box<Business>? _businessBox;
  Box<Goal>? _goalBox;
  Box<Transaction>? _transactionBox;

  Box<Business>? get businessBox => _businessBox;
  Box<Goal>? get goalBox => _goalBox;
  Box<Transaction>? get transactionBox => _transactionBox;

  // Inicializar los boxes
  Future<void> init() async {
    try {
      _businessBox = Hive.box<Business>('businesses');
      _goalBox = Hive.box<Goal>('goals');
      _transactionBox = Hive.box<Transaction>('transactions');
      debugPrint('✅ DataService: Boxes initialized successfully');
    } catch (e) {
      debugPrint('❌ DataService: Error initializing boxes: $e');
    }
  }

  // Guardar negocio con persistencia automática
  Future<void> saveBusiness(Business business) async {
    try {
      if (_businessBox == null) await init();

      if (business.key != null) {
        // Actualizar negocio existente
        await _businessBox?.put(business.key, business);
      } else {
        // Agregar nuevo negocio
        await _businessBox?.add(business);
      }

      // Forzar guardado inmediato
      await _businessBox?.flush();
      notifyListeners();
      debugPrint('✅ Business saved: ${business.name}');
    } catch (e) {
      debugPrint('❌ Error saving business: $e');
    }
  }

  // Eliminar negocio
  Future<void> deleteBusiness(Business business) async {
    try {
      if (business.key != null) {
        // Primero eliminar todas las transacciones asociadas al negocio
        final transactionBox = Hive.box<Transaction>('transactions');
        final transactionsToDelete = <int>[];

        // Encontrar todas las transacciones de este negocio
        for (int i = 0; i < transactionBox.length; i++) {
          final transaction = transactionBox.getAt(i);
          if (transaction?.businessId == business.id) {
            transactionsToDelete.add(i);
          }
        }

        // Eliminar transacciones en orden inverso para mantener índices
        for (int index in transactionsToDelete.reversed) {
          await transactionBox.deleteAt(index);
        }

        // Luego eliminar el negocio
        await _businessBox?.delete(business.key);
        await _businessBox?.flush();
        await transactionBox.flush();

        notifyListeners();
        debugPrint('✅ Business deleted: ${business.name}');
        debugPrint(
            '✅ ${transactionsToDelete.length} transactions deleted for business: ${business.name}');
      }
    } catch (e) {
      debugPrint('❌ Error deleting business: $e');
    }
  }

  // Guardar meta
  Future<void> saveGoal(Goal goal) async {
    try {
      if (_goalBox == null) await init();

      if (goal.key != null) {
        await _goalBox?.put(goal.key, goal);
      } else {
        await _goalBox?.add(goal);
      }

      await _goalBox?.flush();
      notifyListeners();
      debugPrint('✅ Goal saved: ${goal.title}');
    } catch (e) {
      debugPrint('❌ Error saving goal: $e');
    }
  }

  // Eliminar meta
  Future<void> deleteGoal(Goal goal) async {
    try {
      if (goal.key != null) {
        await _goalBox?.delete(goal.key);
        await _goalBox?.flush();
        notifyListeners();
        debugPrint('✅ Goal deleted: ${goal.title}');
      }
    } catch (e) {
      debugPrint('❌ Error deleting goal: $e');
    }
  }

  // Guardar transacción
  Future<void> saveTransaction(Transaction transaction) async {
    try {
      if (_transactionBox == null) await init();

      if (transaction.key != null) {
        await _transactionBox?.put(transaction.key, transaction);
      } else {
        await _transactionBox?.add(transaction);
      }

      await _transactionBox?.flush();
      notifyListeners();
      debugPrint('✅ Transaction saved: ${transaction.id}');
    } catch (e) {
      debugPrint('❌ Error saving transaction: $e');
    }
  }

  // Obtener todos los negocios
  List<Business> getAllBusinesses() {
    return _businessBox?.values.toList() ?? [];
  }

  // Obtener todas las metas
  List<Goal> getAllGoals() {
    return _goalBox?.values.toList() ?? [];
  }

  // Obtener todas las transacciones
  List<Transaction> getAllTransactions() {
    return _transactionBox?.values.toList() ?? [];
  }

  // Forzar guardado de todos los datos
  Future<void> flushAllData() async {
    try {
      await Future.wait([
        _businessBox?.flush() ?? Future.value(),
        _goalBox?.flush() ?? Future.value(),
        _transactionBox?.flush() ?? Future.value(),
      ]);
      debugPrint('✅ All data flushed to disk');
    } catch (e) {
      debugPrint('❌ Error flushing data: $e');
    }
  }

  // Actualizar estado de negocio y notificar a todos los listeners
  Future<void> updateBusinessStatus(Business business, String newStatus) async {
    try {
      if (_businessBox == null) await init();

      // Update the business object
      business.status = newStatus;

      // Set timestamps based on status
      if (newStatus == 'active' && business.startDate == null) {
        business.startDate = DateTime.now().toIso8601String();
      } else if (newStatus == 'completed' && business.endDate == null) {
        business.endDate = DateTime.now().toIso8601String();
      }

      // Save to Hive
      await business.save();
      await _businessBox?.flush();

      // Notify all listeners that data has changed
      notifyListeners();
      debugPrint('✅ Business status updated: ${business.name} -> $newStatus');
    } catch (e) {
      debugPrint('❌ Error updating business status: $e');
      rethrow;
    }
  }

  // Limpiar recursos al cerrar la app
  @override
  Future<void> dispose() async {
    try {
      await flushAllData();
      debugPrint('✅ DataService disposed');
    } catch (e) {
      debugPrint('❌ Error disposing DataService: $e');
    }
    super.dispose();
  }
}
