import 'package:flutter/material.dart';
import 'test_screen_algoritmos_matrices.dart';

class World3SubmoduleAlgoritmosMatricesScreen extends StatelessWidget {
  const World3SubmoduleAlgoritmosMatricesScreen({super.key});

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
        title: const Text('Algoritmos sobre Matrices'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        leading: const BackButton(),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _theoryCard('Multiplicación de matrices', '''
Operación fundamental: product C = A x B donde C[i][j] = sum_k A[i][k] * B[k][j]. Complejidad O(n^3) para multiplicación naive; optimizaciones y algoritmos avanzados existen (Strassen, etc.).
'''),
        const SizedBox(height: 12),
        _theoryCard('Transposición de matrices', '''
Intercambiar filas por columnas. Implementación in-place posible para matrices cuadradas. Operación O(n*m) en general.
'''),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const TestAlgoritmosMatricesScreen(
                    submoduleKey: 'Algoritmos sobre Matrices')));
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
