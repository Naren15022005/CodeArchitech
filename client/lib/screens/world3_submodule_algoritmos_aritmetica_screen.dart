import 'package:flutter/material.dart';
import 'test_screen_algoritmos_aritmetica.dart';

class World3SubmoduleAlgoritmosAritmeticaScreen extends StatelessWidget {
  const World3SubmoduleAlgoritmosAritmeticaScreen({super.key});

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
        title: const Text('Algoritmos de Aritmética'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        leading: const BackButton(),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _theoryCard('Potencias rápidas (exponenciación binaria)', '''
La técnica de exponenciación rápida calcula base^exp en O(log exp) multiplicando potencias por cuadrados sucesivos (ej. exponenciación por binaria). Es útil para grandes exponentes y en aritmética modular.

Pasos básicos:
- Repetir: si el bit actual de exp es 1, multiplicar resultado por base
- base = base * base
- desplazar bits de exp hacia la derecha
'''),
        const SizedBox(height: 12),
        _theoryCard('Algoritmo de Euclides para MCD', '''
Algoritmo clásico para el Máximo Común Divisor: gcd(a, b) = gcd(b, a mod b) hasta que b == 0. Complejidad aproximada O(log min(a,b)).

Pasos básicos (iterativo):
- while b != 0: (a, b) = (b, a % b)
- return a
'''),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const TestAlgoritmosAritmeticaScreen()));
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
