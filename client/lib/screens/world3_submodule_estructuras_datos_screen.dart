import 'package:flutter/material.dart';
import 'test_screen_estructuras_datos.dart';

class World3SubmoduleEstructurasDatosScreen extends StatelessWidget {
  const World3SubmoduleEstructurasDatosScreen({super.key});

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
        // Explicit back arrow and clear submodule title
        leading: const BackButton(color: Color(0xFFAB47BC)),
        title: const Text('Arreglos y Strings'),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _theoryCard('Arreglos (Arrays) y Strings — representación en memoria',
              'Los arrays son bloques contiguos de memoria donde cada elemento ocupa un slot del mismo tamaño (por ejemplo, 4 bytes). Esta organización permite el acceso por índice en tiempo constante O(1) porque la dirección del elemento i se calcula como base + i * tamaño. Ejemplo (pseudocódigo):\n\n`base = &arr[0]; elementAddress = base + index * elementSize;`\n\nLos strings a menudo se representan como arrays de caracteres o bytes (terminados en `\0` en C) o como objetos con longitud almacenada. En lenguajes con strings inmutables (p. ej. Java, Dart en algunos casos), concatenar crea nuevas copias a menos que se use una estructura optimizada (StringBuilder).'),
          _theoryCard('Acceso aleatorio vs secuencial',
              'Acceso aleatorio (random access) significa obtener directamente el elemento por índice sin recorrer el array — O(1). Acceso secuencial requiere iterar hasta el elemento y es O(n).\n\nEjemplo práctico: recorrer un array para buscar el mínimo es secuencial (O(n)). Hacer `arr[500]` es acceso aleatorio (O(1)). En estructuras ligadas (linked list) NO existe acceso aleatorio: acceder al elemento i es O(i).'),
          _theoryCard('Operaciones comunes y complejidades',
              'Búsqueda:\n• Lineal: O(n) — recorre elementos hasta encontrar el valor.\n• Binaria: O(log n) — requiere array ordenado.\n\nOrdenamiento simple:\n• Bubble/Insertion/Selection: O(n^2) — adecuados para n pequeños o casos educativos.\n• Merge/Quick: O(n log n) promedio — preferibles en producción.\n\nStrings y copia:\n• Concatenar strings sin optimización puede ser O(n) por cada concatenación (resultando en O(n^2) si se hace en un bucle). Usar builders o buffers evita copias repetidas.\n\nEjemplo: concatenar 1000 strings con `+=` en un bucle puede ser lento; usar un buffer (StringBuffer) es O(totalLength).'),
          const SizedBox(height: 14),
          _theoryCard('Operaciones en memoria y ejemplos',
              'Indexación segura y errores comunes: acceder fuera de rango (off-by-one) causa bugs. Ejemplo en pseudocódigo:\n\n`for i in 0..n-1: use arr[i]` — correcto. Pero `for i in 0..n: use arr[i]` — produces out of bounds when i == n.\n\nMutabilidad vs inmutabilidad:\n• Arrays: generalmente mutables — se puede asignar `arr[2] = 10`.\n• Strings: muchos lenguajes tratan strings como inmutables — al modificar, se crea uno nuevo. Esto impacta rendimiento y memoria.'),
          const SizedBox(height: 14),
          _theoryCard('Buenas prácticas y recomendaciones',
              '• Prefiere operaciones que no copien datos innecesariamente (usar referencias, slices o views si el lenguaje las soporta).\n• Cuando trabajes con grandes concatenaciones, usa builders/buffers.\n• Comprueba siempre límites antes de acceder por índice.\n• Para búsquedas repetidas, considera estructuras auxiliares (hash map, índice) en lugar de búsquedas lineales.'),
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
                // Push an exam-only screen (no theory tabs)
                Navigator.of(context).push(MaterialPageRoute(builder: (_) {
                  return Scaffold(
                    backgroundColor: const Color(0xFF121212),
                    appBar: AppBar(
                      title: const Text('Examen — Arreglos y Strings'),
                      backgroundColor: const Color(0xFF121212),
                      elevation: 0,
                    ),
                    body: const Padding(
                      padding: EdgeInsets.all(18.0),
                      child: TestEstructurasDatosExam(),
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
