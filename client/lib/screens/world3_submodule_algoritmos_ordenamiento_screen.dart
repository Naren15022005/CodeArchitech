import 'package:flutter/material.dart';
import 'test_screen_algoritmos_ordenamiento.dart';

class World3SubmoduleAlgoritmosOrdenamientoScreen extends StatelessWidget {
  const World3SubmoduleAlgoritmosOrdenamientoScreen({super.key});

  Widget _theoryCard(String title, String body) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFAB47BC).withOpacity(.18)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 8),
          Text(body,
              style: const TextStyle(color: Colors.white70, height: 1.4)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Algoritmos de Ordenamiento'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        leading: const BackButton(),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _theoryCard('Burbuja (Bubble Sort)', '''
Comparaciones adyacentes repetidas que mueven el mayor al final por cada pasada. Complejidad promedio y peor O(n^2). Fácil de entender, poco eficiente para grandes n.
'''),
        const SizedBox(height: 12),
        _theoryCard('Inserción (Insertion Sort)', '''
Construye la lista ordenada insertando elemento por elemento en su posición correcta. Complejidad promedio O(n^2), eficiente para pequeñas entradas o casi ordenadas.
'''),
        const SizedBox(height: 12),
        _theoryCard('Selección (Selection Sort)', '''
Busca el mínimo repetidamente y lo coloca en la posición correcta. O(n^2) siempre; pocas escrituras comparado con otros O(n^2).
'''),
        const SizedBox(height: 12),
        _theoryCard('Merge Sort', '''
Algoritmo divide y vencerás: divide la lista, ordena las mitades y las fusiona. Complejidad O(n log n) garantizada. Necesita memoria adicional para la fusión.
'''),
        const SizedBox(height: 12),
        _theoryCard('Quick Sort', '''
Divide y vencerás con pivote: particiona en torno a un pivote y ordena recursivamente. Mejor promedio O(n log n), peor O(n^2) en pivote adverso; elegir buen pivote o aleatorizar ayuda.
'''),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const TestAlgoritmosOrdenamientoScreen()));
          },
          icon: const Icon(Icons.quiz),
          label: const Text('Ir a examen'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFAB47BC),
          ),
        ),
      ]),
    );
  }
}
