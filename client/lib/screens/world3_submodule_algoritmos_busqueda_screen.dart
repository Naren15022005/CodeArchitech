import 'package:flutter/material.dart';
import 'test_screen_algoritmos_busqueda.dart';

class World3SubmoduleAlgoritmosBusquedaScreen extends StatelessWidget {
  const World3SubmoduleAlgoritmosBusquedaScreen({super.key});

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
        title: const Text('Algoritmos de Búsqueda'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        leading: const BackButton(),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _theoryCard('Búsqueda Lineal', '''
Búsqueda secuencial a través de los elementos de una estructura (array/lista). Complejidad O(n). Útil para estructuras pequeñas o no ordenadas.

Pasos básicos:
- Recorrer desde el inicio hasta el final
- Comparar cada elemento con el objetivo
- Devolver índice si se encuentra, -1 si no
'''),
        const SizedBox(height: 12),
        _theoryCard('Búsqueda Binaria', '''
Requiere una colección ordenada. Divide el rango de búsqueda en dos cada iteración comparando con el elemento medio. Complejidad O(log n).

Pasos básicos:
- Establecer low = 0, high = n-1
- Mientras low <= high:
  - mid = (low + high) ~/ 2
  - si arr[mid] == target -> encontrado
  - si arr[mid] < target -> low = mid + 1
  - sino -> high = mid - 1
'''),
        const SizedBox(height: 12),
        _theoryCard('Comparación y uso', '''
La elección depende de tamaño y orden: si la colección no está ordenada, usar lineal; si está ordenada y se harán muchas búsquedas, invertir en ordenar + binaria.

Ejemplo de uso: arrays pequeños, listas enlazadas (lineal); arrays ordenados, búsqueda frecuente (binaria).
'''),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const TestAlgoritmosBusquedaScreen()));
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
