import 'package:hive_flutter/hive_flutter.dart';
import '../models/business.dart';
import '../models/transaction.dart';

class DatabaseCleaner {
  static Future<void> cleanDuplicateBusinesses() async {
    final businessBox = Hive.box<Business>('businesses');
    final transactionBox = Hive.box<Transaction>('transactions');
    
    print('=== LIMPIEZA DE BASE DE DATOS ===');
    
    // Mostrar todos los negocios
    print('📋 NEGOCIOS ENCONTRADOS:');
    final businesses = businessBox.values.toList();
    final businessIds = businesses.map((b) => b.id).toSet();
    
    for (var business in businesses) {
      print('  - ID: ${business.id}, Nombre: "${business.name}", Creado: ${business.createdAt}');
    }
    
    // Mostrar todas las transacciones
    print('\n💰 TRANSACCIONES ENCONTRADAS:');
    final transactions = transactionBox.values.toList();
    final orphanedTransactions = <int>[];
    
    for (int i = 0; i < transactionBox.length; i++) {
      final transaction = transactionBox.getAt(i);
      if (transaction != null) {
        final isOrphaned = !businessIds.contains(transaction.businessId);
        print('  - ${transaction.type.toUpperCase()}: \$${transaction.amount} COP');
        print('    Business: ${transaction.businessId}, Desc: "${transaction.description}"');
        print('    Fecha: ${transaction.date}${isOrphaned ? ' ⚠️ HUÉRFANA' : ' ✅ VÁLIDA'}');
        
        if (isOrphaned) {
          orphanedTransactions.add(i);
        }
      }
    }
    
    // Limpiar transacciones huérfanas
    if (orphanedTransactions.isNotEmpty) {
      print('\n🧹 LIMPIANDO TRANSACCIONES HUÉRFANAS:');
      for (int index in orphanedTransactions.reversed) {
        final transaction = transactionBox.getAt(index);
        await transactionBox.deleteAt(index);
        print('  ✅ Eliminada: \$${transaction?.amount} - ${transaction?.description}');
      }
      print('🎉 Se eliminaron ${orphanedTransactions.length} transacciones huérfanas');
    } else {
      print('\n✨ No se encontraron transacciones huérfanas');
    }
    
    // Buscar negocios duplicados (mismo nombre)
    Map<String, List<Business>> businessesByName = {};
    for (var business in businesses) {
      if (!businessesByName.containsKey(business.name)) {
        businessesByName[business.name] = [];
      }
      businessesByName[business.name]!.add(business);
    }
    
    print('\n🔍 ANÁLISIS DE DUPLICADOS:');
    bool foundDuplicates = false;
    for (var entry in businessesByName.entries) {
      if (entry.value.length > 1) {
        foundDuplicates = true;
        print('  ⚠️  DUPLICADO: "${entry.key}" aparece ${entry.value.length} veces');
        for (var business in entry.value) {
          print('     - ID: ${business.id}');
        }
      }
    }
    
    if (!foundDuplicates) {
      print('✨ No se encontraron negocios duplicados');
    }
  }
  
  static Future<void> deleteBusinessAndTransactions(String businessId) async {
    final businessBox = Hive.box<Business>('businesses');
    final transactionBox = Hive.box<Transaction>('transactions');
    
    // Eliminar el negocio
    final businessKey = businessBox.values
        .toList()
        .indexWhere((business) => business.id == businessId);
    
    if (businessKey != -1) {
      await businessBox.deleteAt(businessKey);
      print('✅ Negocio $businessId eliminado');
    }
    
    // Eliminar todas sus transacciones
    final transactionKeys = <int>[];
    for (int i = 0; i < transactionBox.length; i++) {
      final transaction = transactionBox.getAt(i);
      if (transaction?.businessId == businessId) {
        transactionKeys.add(i);
      }
    }
    
    // Eliminar en orden inverso para no cambiar los índices
    transactionKeys.reversed.forEach((key) async {
      await transactionBox.deleteAt(key);
    });
    
    print('✅ ${transactionKeys.length} transacciones eliminadas para negocio $businessId');
  }
}
