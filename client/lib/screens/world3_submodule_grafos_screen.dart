import 'package:flutter/material.dart';
import 'test_screen_grafos.dart';

class World3SubmoduleGrafosScreen extends StatelessWidget {
  const World3SubmoduleGrafosScreen({super.key});

  Widget _theoryCard(String title, String desc) {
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
          ],
        ),
      ),
    );
  }

  Widget _exampleCard(String title, String content) {
    return Card(
      color: const Color(0xFF181818),
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb, color: Color(0xFFAB47BC)),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0xFFAB47BC),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(fontSize: 15, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Grafos y Teoría de Grafos'),
        backgroundColor: const Color(0xFF121212),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _theoryCard('Conceptos básicos: vértices, aristas, grados',
              'Un grafo es una estructura matemática que modela relaciones entre objetos. Está compuesto por:\n\n• Vértices (o nodos): Representan los objetos o puntos.\n• Aristas (o enlaces): Representan las conexiones entre los vértices.\n\nEl grado de un vértice es el número de aristas que inciden en él. En grafos dirigidos, se distingue entre grado de entrada (aristas que llegan) y grado de salida (aristas que salen).\n\nLos grafos se usan para modelar redes sociales, mapas, circuitos, rutas, etc.'),
          _exampleCard('Ejemplo de grafo simple',
              'Vértices: A, B, C, D\nAristas: (A-B), (A-C), (B-D)\n\nGrado de A: 2 (conectado a B y C)\nGrado de B: 2 (conectado a A y D)\nGrado de C: 1 (conectado a A)\nGrado de D: 1 (conectado a B)'),
          _theoryCard('Tipos de grafos: dirigidos, no dirigidos, ponderados',
              '• Grafo no dirigido: Las aristas no tienen dirección, la relación es bidireccional.\n• Grafo dirigido (dígrafo): Las aristas tienen dirección, representadas por flechas.\n• Grafo ponderado: Cada arista tiene un peso o valor asociado (por ejemplo, distancia, costo, tiempo).\n\nUn grafo puede ser dirigido y ponderado a la vez.\n\nRepresentación:\n- Matriz de adyacencia: Matriz cuadrada donde la celda (i,j) indica si hay arista de i a j.\n- Lista de adyacencia: Para cada vértice, una lista de sus vecinos.'),
          _exampleCard('Ejemplo de grafo dirigido y ponderado',
              'Vértices: X, Y, Z\nAristas: (X→Y, peso 3), (Y→Z, peso 2), (Z→X, peso 5)\n\nMatriz de adyacencia:\n   X Y Z\nX  0 3 0\nY  0 0 2\nZ  5 0 0'),
          _theoryCard('Recorridos en grafos: BFS y DFS (conceptual)',
              '• Recorrido en anchura (BFS, Breadth-First Search): Explora todos los vecinos de un vértice antes de pasar a los vecinos de los vecinos. Útil para encontrar caminos más cortos en grafos no ponderados.\n\n• Recorrido en profundidad (DFS, Depth-First Search): Explora tan lejos como sea posible a lo largo de cada rama antes de retroceder. Útil para detectar ciclos, componentes conexas, etc.\n\nAmbos algoritmos pueden implementarse con estructuras de datos simples (colas para BFS, pilas para DFS) y son fundamentales en informática.'),
          _exampleCard('Ejemplo de recorrido BFS y DFS',
              'Grafo:\nVértices: 1, 2, 3, 4\nAristas: (1-2), (1-3), (2-4), (3-4)\n\nBFS desde 1: 1 → 2 → 3 → 4\nDFS desde 1: 1 → 2 → 4 → 3 (una posible variante)'),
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
                  MaterialPageRoute(builder: (_) => const TestScreenGrafos()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
