import 'package:flutter/material.dart';
import 'test_screen_algoritmos_recursivos.dart';

class World3SubmoduleAlgoritmosRecursivosScreen extends StatelessWidget {
  const World3SubmoduleAlgoritmosRecursivosScreen({super.key});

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
        title: const Text('Algoritmos Recursivos Matemáticos'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        leading: const BackButton(),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _theoryCard('Factorial', '''
El factorial de un número natural n (nota: n!) es el producto de todos los enteros positivos <= n.
Definición recursiva: n! = n * (n-1)! con 0! = 1.
Implementación recursiva simple y su versión iterativa. Atención al crecimiento rápido y al overflow.
'''),
        const SizedBox(height: 12),
        _theoryCard('Fibonacci', '''
La sucesión de Fibonacci está definida por F(0)=0, F(1)=1 y F(n)=F(n-1)+F(n-2).
Explicar implementación recursiva simple (exponencial), memoización y DP para evitar recomputación.
'''),
        const SizedBox(height: 12),
        _theoryCard('Torres de Hanói', '''
Problema clásico de recursividad: mover n discos entre tres postes con la regla de nunca colocar disco mayor sobre menor.
Solución recursiva: mover n-1 discos al poste auxiliar, mover el mayor al destino, mover n-1 desde auxiliar a destino. Complejidad O(2^n).
'''),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const TestAlgoritmosRecursivosScreen(
                    submoduleKey: 'Algoritmos Recursivos Matemáticos')));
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
