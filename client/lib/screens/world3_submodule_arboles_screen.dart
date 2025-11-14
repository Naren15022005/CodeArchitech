import 'package:flutter/material.dart';
import 'test_screen_arboles.dart';

class World3SubmoduleArbolesScreen extends StatelessWidget {
  const World3SubmoduleArbolesScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        leading: const BackButton(color: Color(0xFFAB47BC)),
        title: const Text('Árboles'),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _theoryCard('Árbol binario y BST',
              '''Un árbol binario es una estructura jerárquica donde cada nodo tiene hasta dos hijos (izquierdo y derecho).

Un Binary Search Tree (BST) es un árbol binario con la propiedad: para cualquier nodo N, todos los valores en el subárbol izquierdo son menores o iguales a N, y todos los valores en el subárbol derecho son mayores. Esto permite operaciones promedio O(log n) para búsqueda/inserción/eliminación en árboles balanceados.'''),
          _theoryCard(
              'Recorridos: preorden, inorden, postorden', '''Recorridos comunes:

• Preorden (N L R): visitar nodo, recorrer izquierda, recorrer derecha.
• Inorden (L N R): recorrer izquierda, visitar nodo, recorrer derecha — en BST produce los valores en orden ascendente.
• Postorden (L R N): recorrer izquierda, recorrer derecha, visitar nodo.

Pseudocódigo (recursivo) — inorden:
function inorder(node):
  if node == null: return
  inorder(node.left)
  visit(node)
  inorder(node.right)'''),
          _theoryCard('Aplicación en expresiones aritméticas',
              '''Las expresiones aritméticas pueden representarse con árboles (expression trees) donde las hojas son operandos y los nodos internos son operadores. Evaluar el árbol con un recorrido postorden produce el resultado.

Ejemplo: la expresión (3 + 4) * 2 se representa como operador * en la raíz, con subárbol izquierdo (+ 3 4) y subárbol derecho (2). Evaluando postorden se obtiene 14.'''),
          const SizedBox(height: 18),
          Center(
            child: ElevatedButton.icon(
              icon: const Icon(Icons.quiz, color: Color(0xFFAB47BC)),
              label: const Text('Ir a examen'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E1E1E),
                foregroundColor: const Color(0xFFAB47BC),
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                side: const BorderSide(color: Color(0xFFAB47BC)),
              ),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) {
                  return Scaffold(
                    backgroundColor: const Color(0xFF121212),
                    appBar: AppBar(
                      title: const Text('Examen — Árboles'),
                      backgroundColor: const Color(0xFF121212),
                      elevation: 0,
                    ),
                    body: const Padding(
                      padding: EdgeInsets.all(18.0),
                      child: TestArbolesExam(),
                    ),
                  );
                }));
              },
            ),
          ),
          const SizedBox(height: 26),
        ],
      ),
    );
  }
}
