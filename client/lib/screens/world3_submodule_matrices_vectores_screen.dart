import 'package:flutter/material.dart';
import 'test_screen_matrices_vectores.dart';

class World3SubmoduleMatricesVectoresScreen extends StatelessWidget {
  Widget _exampleCard(String title, String content) {
    return Card(
      color: const Color(0xFF181818), // más oscuro que el theoryCard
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
                    color: Color(
                        0xFFAB47BC), // morado igual que el título de theoryCard
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(
                  fontSize: 15, color: Colors.white70), // igual que theoryCard
            ),
          ],
        ),
      ),
    );
  }

  const World3SubmoduleMatricesVectoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Matrices y Vectores'),
        backgroundColor: const Color(0xFF121212),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _theoryCard('Operaciones básicas',
              'Las matrices y los vectores son estructuras fundamentales en matemáticas y programación.\n\n- Un vector es una lista ordenada de números (elementos).\n- Una matriz es una tabla de números organizada en filas y columnas.\n\nOperaciones básicas:\n• Suma y resta: Solo se pueden sumar/restar matrices o vectores del mismo tamaño, operando elemento a elemento.\n• Multiplicación escalar: Multiplicar cada elemento por un número.\n• Multiplicación de matrices: Solo es posible si el número de columnas de la primera matriz coincide con el número de filas de la segunda. El elemento (i, j) del resultado es la suma de los productos de la fila i de la primera matriz por la columna j de la segunda.'),
          _exampleCard('Ejemplo de suma y multiplicación',
              'Suma de matrices:\nA = [[1,2],[3,4]]\nB = [[5,6],[7,8]]\nA+B = [[1+5,2+6],[3+7,4+8]] = [[6,8],[10,12]]\n\nMultiplicación escalar:\n2 × [3,4] = [6,8]\n\nMultiplicación de matrices:\nA = [[1,2],[3,4]], B = [[2,0],[1,2]]\nA×B = [[1×2+2×1, 1×0+2×2],[3×2+4×1, 3×0+4×2]] = [[4,4],[10,8]]'),
          _theoryCard('Determinantes e inversas (conceptual)',
              'El determinante es un número asociado a matrices cuadradas (mismo número de filas y columnas).\n• Si el determinante es 0, la matriz no tiene inversa.\n• La inversa de una matriz A es otra matriz B tal que A·B = Identidad.\n\nCálculo de determinantes:\n- 2x2: ad - bc\n- 3x3: Regla de Sarrus o cofactores\n\nLa inversa se usa para resolver sistemas de ecuaciones y en transformaciones.'),
          _exampleCard('Ejemplo de determinante e inversa',
              'Determinante 2x2:\nA = [[2,3],[1,4]]\ndet(A) = 2×4 - 3×1 = 8 - 3 = 5\n\nInversa conceptual:\nSi det(A) ≠ 0, existe A⁻¹ tal que A·A⁻¹ = Identidad.'),
          _theoryCard('Aplicación en gráficos y transformaciones',
              'Las matrices permiten representar y calcular transformaciones geométricas (traslación, rotación, escalado) en gráficos por computadora.\n\nLas transformaciones sucesivas se pueden combinar multiplicando matrices.'),
          _exampleCard('Ejemplo de rotación',
              'Rotar un punto (x, y) 90°:\nMatriz de rotación: [[0, -1],[1, 0]]\n(x, y) × [[0, -1],[1, 0]] = (y, -x)'),
          _theoryCard('Representación en memoria',
              'En programación, los vectores suelen representarse como arrays unidimensionales.\nLas matrices se representan como arrays de arrays (bidimensionales) o como un solo array con acceso calculado.'),
          _exampleCard('Ejemplo de representación en memoria',
              'Matriz 3x3 como array lineal:\n[1,2,3,4,5,6,7,8,9]\nAcceso a (i,j): i*columnas + j\nPor ejemplo, (2,1) en matriz 3x3: 2*3+1=7 (índice 7, valor 8)'),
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
                  MaterialPageRoute(
                      builder: (_) => const TestScreenMatricesVectores()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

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
}
