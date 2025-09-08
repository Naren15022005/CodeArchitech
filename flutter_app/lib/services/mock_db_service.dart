import '../models/business.dart';
import '../models/goal.dart';

class MockDbService {
  // Simula negocios guardados
  List<Business> getBusinesses() {
    return [
      Business(
          id: '1',
          name: 'Tienda Don Pepe',
          type: 'shop',
          description: 'Tienda de abarrotes',
          color: '#51cf66',
          createdAt: '2024-01-10'),
      Business(
          id: '2',
          name: 'Barbería El Corte',
          type: 'barber',
          description: 'Barbería moderna',
          color: '#a29bfe',
          createdAt: '2023-11-05'),
    ];
  }

  // Simula metas guardadas
  List<Goal> getGoals() {
    return [
      Goal(title: 'Meta 1', targetAmount: 1000, progress: 60),
      Goal(title: 'Meta 2', targetAmount: 500, progress: 30),
    ];
  }

  // Simula transacciones por negocio
  List<Map<String, dynamic>> getTransactions(String businessId) {
    if (businessId == '1') {
      return [
        {'type': 'income', 'amount': 800},
        {'type': 'expense', 'amount': 300},
      ];
    } else if (businessId == '2') {
      return [
        {'type': 'income', 'amount': 400},
        {'type': 'expense', 'amount': 200},
      ];
    }
    return [];
  }
}
