import 'package:flutter/material.dart';

/// Submódulo 3.1.1 — Aritmética (Versión Simplificada)
class World3SubmoduleAritmeticaSimpleScreen extends StatelessWidget {
  const World3SubmoduleAritmeticaSimpleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Aritmética Básica'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calculate,
              size: 80,
              color: Color(0xFFAB47BC),
            ),
            SizedBox(height: 20),
            Text(
              'Submódulo de Aritmética',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Operaciones básicas y algoritmos fundamentales',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
