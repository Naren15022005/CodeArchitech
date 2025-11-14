import 'package:flutter/material.dart';
import 'test_screen.dart';

class World3SubmoduleEstructurasMatematicasScreen extends StatelessWidget {
  const World3SubmoduleEstructurasMatematicasScreen({super.key});

  final Color accent = const Color(0xFFAB47BC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Teoría de Números para Programación'),
        backgroundColor: const Color(0xFF121212),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _theoryCard(
              context,
              'Divisibilidad',
              'Un número a es divisible por b si existe un entero k tal que a = b × k. El residuo de la división es cero.',
              'Ejemplo: 12 es divisible por 3 porque 12 = 3 × 4.'),
          _theoryCard(
              context,
              'Máximo Común Divisor (MCD)',
              'El MCD de dos números es el mayor número que los divide a ambos. El algoritmo de Euclides es eficiente para calcularlo.',
              'MCD(60, 48) = 12'),
          _theoryCard(
              context,
              'Mínimo Común Múltiplo (MCM)',
              'El MCM de dos números es el menor múltiplo común distinto de cero. Se calcula como (a × b) / MCD(a, b).',
              'MCM(12, 18) = (12 × 18) / MCD(12, 18) = 36'),
          _theoryCard(
              context,
              'Números Primos',
              'Un número primo solo es divisible por 1 y por sí mismo. Son la base de la teoría de números y la criptografía.',
              'Ejemplos: 2, 3, 5, 7, 11, 13, 17, 19...'),
          _theoryCard(
              context,
              'Criba de Eratóstenes',
              'Algoritmo clásico para encontrar todos los primos menores o iguales a n. Marca múltiplos de cada primo como no primos.',
              'Ejemplo: Primos hasta 20: 2, 3, 5, 7, 11, 13, 17, 19.'),
          _theoryCard(
              context,
              'Congruencias y Aritmética Modular',
              'a ≡ b (mod m) significa que a y b dejan el mismo residuo al dividirse por m. Permite operar con residuos. Es la base de algoritmos de cifrado y hashing.',
              'Ejemplo: 17 ≡ 2 (mod 5) porque 17 y 2 dejan el mismo residuo al dividirse por 5.'),
          _theoryCard(
              context,
              'Aplicaciones en Criptografía y Hashing',
              'La seguridad de muchos sistemas se basa en la dificultad de factorizar números grandes o calcular logaritmos discretos. Las funciones hash usan aritmética modular para distribuir datos de manera uniforme.',
              'Ejemplo: Algoritmos como RSA y funciones hash usan teoría de números.'),
          const SizedBox(height: 24),
          Center(
            child: ElevatedButton.icon(
              icon: const Icon(Icons.quiz, color: Color(0xFFAB47BC)),
              label: const Text('Ir a examen'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E1E1E),
                foregroundColor: const Color(0xFFAB47BC),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                side: const BorderSide(color: Color(0xFFAB47BC)),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const TestScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _theoryCard(
      BuildContext context, String title, String desc, String example) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFAB47BC))),
            const SizedBox(height: 8),
            Text(desc,
                style: const TextStyle(color: Colors.white70, fontSize: 15)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(example,
                  style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'monospace',
                      fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}
