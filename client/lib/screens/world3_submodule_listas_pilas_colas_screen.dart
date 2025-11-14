import 'package:flutter/material.dart';
import 'test_screen_listas_pilas_colas.dart';

class World3SubmoduleListasPilasColasScreen extends StatelessWidget {
  const World3SubmoduleListasPilasColasScreen({super.key});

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
        title: const Text('Listas, Pilas y Colas'),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _theoryCard('Conceptos: Listas, Pilas y Colas',
              '''Listas: colecciones ordenadas que permiten inserción y eliminación en posiciones arbitrarias.

Ejemplo (pseudocódigo, lista enlazada simple):
node = Node(value)
node.next = head
head = node   // insert at head — O(1)

Pilas (Stacks): LIFO — último en entrar, primero en salir. Operaciones básicas: push, pop, peek. Se implementan con arrays o listas enlazadas.

Colas (Queues): FIFO — primero en entrar, primero en salir. Operaciones: enqueue (añadir al final), dequeue (quitar del frente). Una implementación circular en arrays evita mover datos al realizar operaciones.'''),
          _theoryCard('Usos y complejidades', '''Listas enlazadas:
• Inserción/eliminación en cabeza: O(1).
• Acceso por índice: O(n).

Arrays (listas contiguas):
• Acceso por índice: O(1).
• Inserción/eliminación en medio: O(n) (por desplazamiento de elementos).

Pilas/Colas:
• push/pop/enqueue/dequeue: O(1) en implementaciones adecuadas (linked list o ring buffer).

Ejemplo práctico — elegir estructura:
• Si necesitas acceso rápido por índice: usa array/lista contigua.
• Si necesitas inserciones frecuentes en medio sin reubicar: usa lista enlazada.'''),
          _theoryCard('Aplicación: Notación postfija (RPN) y evaluación',
              '''RPN permite evaluar expresiones sin paréntesis usando una pila.

Algoritmo (pseudocódigo):
for each token in tokens:
  if token es número:
    stack.push(token)
  else if token es operador:
    b = stack.pop()
    a = stack.pop()
    result = apply(operator, a, b)
    stack.push(result)
return stack.pop()

Ejemplo: 3 4 + 2 *  ->
push 3
push 4
encuentra + -> pop 4, pop 3 -> push 7
push 2
encuentra * -> pop 2, pop 7 -> push 14
resultado: 14'''),
          _theoryCard('Recursividad y pila de ejecución',
              '''Cada llamada recursiva añade un frame en la pila de ejecución con parámetros, variables locales y la dirección de retorno. Entender esto ayuda a estimar la profundidad máxima y riesgo de stack overflow.

Ejemplo (factorial recursivo):
function fact(n):
  if n <= 1: return 1
  return n * fact(n-1)

Si n es grande, la pila puede crecer O(n). Para convertir a iterativo: usar una pila explícita o un bucle para mantener el estado.'''),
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
                      title: const Text('Examen — Listas, Pilas y Colas'),
                      backgroundColor: const Color(0xFF121212),
                      elevation: 0,
                    ),
                    body: const Padding(
                      padding: EdgeInsets.all(18.0),
                      child: TestListasPilasColasExam(),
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
