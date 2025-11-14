import 'package:flutter/material.dart';
import 'world3_aritmetica_full.dart';
import 'world3_submodule_estructuras_matematicas_screen.dart';
import 'world3_submodule_matrices_vectores_screen.dart';
import 'world3_submodule_grafos_screen.dart';
import 'world3_submodule_probabilidad_screen.dart';
import 'world3_submodule_estructuras_datos_screen.dart';
import 'world3_submodule_listas_pilas_colas_screen.dart';
import 'world3_submodule_conjuntos_mapas_screen.dart';
import 'world3_submodule_arboles_screen.dart';
import 'world3_submodule_algoritmos_busqueda_screen.dart';
import 'world3_submodule_algoritmos_ordenamiento_screen.dart';
import 'world3_submodule_algoritmos_aritmetica_screen.dart';
import 'world3_submodule_algoritmos_matrices_screen.dart';
import 'world3_submodule_algoritmos_recursivos_screen.dart';
import '../services/progress_tracker.dart';

/// Mundo 3 — Vista inicial con acordeones para categorías. Conserva color púrpura.
class World3NumericScreen extends StatefulWidget {
  const World3NumericScreen({super.key});
  @override
  State<World3NumericScreen> createState() => _World3NumericScreenState();
}

class _World3NumericScreenState extends State<World3NumericScreen> {
  final List<_NumericCategory> _cats = _categories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Mundo 3 — Laberinto Numérico'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _cats.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) return _header();
          if (index == 1) return _objective();
          final cat = _cats[index - 2];
          return Padding(
            padding: EdgeInsets.only(top: index == 2 ? 20 : 14),
            child: _CategoryAccordion(category: cat),
          );
        },
      ),
    );
  }

  Widget _header() {
    // Compute overall progress across all categories' submodules
    final allKeys = _cats.expand((c) => c.submodules).toList();
    final overall = ProgressTracker.getModuleProgress(allKeys);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Laberinto Numérico',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 8),
          const Text(
            'Explora fundamentos matemáticos, lógica, estructuras y algoritmos numéricos. Cada categoría se expandirá en submódulos interactivos.',
            style: TextStyle(fontSize: 14, color: Colors.white70, height: 1.3),
          ),
          const SizedBox(height: 12),
          // Overall Mundo 3 progress
          LinearProgressIndicator(
            value: overall,
            backgroundColor: Colors.white12,
            color: const Color(0xFFAB47BC),
            minHeight: 8,
          ),
          const SizedBox(height: 8),
          Text('${(overall * 100).toInt()}% completado del Mundo 3',
              style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _objective() => Container(
        margin: const EdgeInsets.only(top: 24),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(Icons.emoji_objects, color: Colors.amber, size: 20),
              SizedBox(width: 8),
              Text('Objetivo del Mundo 3',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ]),
            SizedBox(height: 8),
            Text(
              'Dominar fundamentos matemáticos y lógicos para construir y optimizar estructuras y algoritmos numéricos con rigor y eficiencia.',
              style:
                  TextStyle(fontSize: 14, color: Colors.white70, height: 1.4),
            ),
          ],
        ),
      );
}

// ------------------------------------------------------------
// Accordion Card
// ------------------------------------------------------------
class _CategoryAccordion extends StatefulWidget {
  final _NumericCategory category;
  const _CategoryAccordion({required this.category});
  @override
  State<_CategoryAccordion> createState() => _CategoryAccordionState();
}

class _CategoryAccordionState extends State<_CategoryAccordion> {
  bool _open = false;

  void _toggle() => setState(() => _open = !_open);
  void _openDetail() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => World3CategoryDetailScreen(category: widget.category),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.category;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFAB47BC).withOpacity(.35)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFAB47BC).withOpacity(.18),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(c.icon, color: const Color(0xFFAB47BC), size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _openDetail,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.title,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(c.subtitle,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.white70)),
                  ],
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: _toggle,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: AnimatedRotation(
                  turns: _open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(Icons.keyboard_arrow_down,
                      color: Colors.white70, size: 26),
                ),
              ),
            )
          ]),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.only(top: 12, right: 4, bottom: 2),
              child: Column(children: [
                for (final s in c.submodules)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(6),
                      onTap: () => _navigateToSubmodule(context, 0, s),
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 2),
                              child: Icon(Icons.chevron_right,
                                  size: 16, color: Colors.white54),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(s,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.white70,
                                      height: 1.25)),
                            ),
                          ]),
                    ),
                  ),
                if (c.submodules.isEmpty)
                  const Text('Submódulos próximamente...',
                      style: TextStyle(fontSize: 12, color: Colors.white54)),
              ]),
            ),
            crossFadeState:
                _open ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 220),
          )
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// Detalle de categoría
// ------------------------------------------------------------
class World3CategoryDetailScreen extends StatefulWidget {
  final _NumericCategory category;
  const World3CategoryDetailScreen({super.key, required this.category});
  @override
  State<World3CategoryDetailScreen> createState() =>
      _World3CategoryDetailScreenState();
}

class _World3CategoryDetailScreenState
    extends State<World3CategoryDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    final prog = ProgressTracker.getModuleProgress(category.submodules);
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(category.title),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header card (solo información de la categoría)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(14),
              border:
                  Border.all(color: const Color(0xFFAB47BC).withOpacity(.35)),
            ),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFAB47BC).withOpacity(.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(category.icon,
                      color: const Color(0xFFAB47BC), size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(category.title,
                          style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                      const SizedBox(height: 4),
                      Text(category.subtitle,
                          style: const TextStyle(
                              fontSize: 13, color: Colors.white70)),
                    ],
                  ),
                ),
              ]),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                  value: prog,
                  backgroundColor: Colors.white12,
                  color: const Color(0xFFAB47BC),
                  minHeight: 8),
              const SizedBox(height: 8),
              Text('${(prog * 100).toInt()}% completado',
                  style: const TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 16),

          // Descripción detallada
          if (category.description != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Descripción',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 8),
                  Text(category.description!,
                      style: const TextStyle(
                          fontSize: 14, color: Colors.white70, height: 1.4)),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Lista de submódulos
          const Text('Submódulos',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 12),

          if (category.submodules.isNotEmpty)
            for (int i = 0; i < category.submodules.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _SubmoduleCard(
                  index: i + 1,
                  raw: category.submodules[i],
                  onTap: () => _navigateToSubmodule(
                      context, i + 1, category.submodules[i]),
                ),
              )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              child: const Text('Submódulos próximamente disponibles...',
                  style: TextStyle(fontSize: 14, color: Colors.white54)),
            ),
        ],
      ),
    );
  }
}

// Función de navegación para submódulos (más robusta)
void _navigateToSubmodule(BuildContext context, int index, String title) {
  // Normalize: lowercase and remove common accents to avoid mismatches
  String _normalize(String s) {
    final withLower = s.toLowerCase();
    // Simple accent removal for Spanish characters
    return withLower
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ñ', 'n');
  }

  final n = _normalize(title);

  // Match more specific roots to avoid ambiguous matches (e.g. 'arbol' vs 'aritm')
  if (n.contains('teoria de numeros') || n.contains('teoria de n')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleEstructurasMatematicasScreen(),
    ));
    return;
  }

  // Ensure 'arbol' checked before 'aritm' since descriptions may include 'aritmetica'
  if (n.contains('arbol')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleArbolesScreen(),
    ));
    return;
  }

  // Specific: Algoritmos de Aritmética (potencias rápidas, Euclides para MCD)
  if (n.contains('poten') ||
      n.contains('euclid') ||
      n.contains('mcd') ||
      (n.contains('aritmet') && n.contains('algorit'))) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleAlgoritmosAritmeticaScreen(),
    ));
    return;
  }

  if (n.contains('aritm') || n.contains('aritmetica')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3AritmeticaFullScreen(),
    ));
    return;
  }

  if (n.contains('matrices')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleMatricesVectoresScreen(),
    ));
    return;
  }

  if (n.contains('matriz') ||
      n.contains('multiplic') ||
      n.contains('transpos')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleAlgoritmosMatricesScreen(),
    ));
    return;
  }

  // Algoritmos Recursivos Matemáticos: factorial, fibonacci, torres de hanoi
  if (n.contains('recurs') ||
      n.contains('factor') ||
      n.contains('fibonacci') ||
      n.contains('hanoi') ||
      n.contains('hanoi') ||
      n.contains('torre')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleAlgoritmosRecursivosScreen(),
    ));
    return;
  }

  if (n.contains('busqu') || n.contains('lineal') || n.contains('binaria')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleAlgoritmosBusquedaScreen(),
    ));
    return;
  }

  if (n.contains('orden') ||
      n.contains('burbuja') ||
      n.contains('inser') ||
      n.contains('seleccio') ||
      n.contains('merge') ||
      n.contains('quick')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleAlgoritmosOrdenamientoScreen(),
    ));
    return;
  }

  if (n.contains('grafos')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleGrafosScreen(),
    ));
    return;
  }

  if (n.contains('probabilidad')) {
    Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => const World3SubmoduleProbabilidadScreen()));
    return;
  }

  if (n.contains('arregl')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleEstructurasDatosScreen(),
    ));
    return;
  }

  if (n.contains('lista') || n.contains('pil') || n.contains('cola')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleListasPilasColasScreen(),
    ));
    return;
  }

  if (n.contains('conjunt') || n.contains('mapa') || n.contains('hash')) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const World3SubmoduleConjuntosMapasScreen(),
    ));
    return;
  }

  // (check for 'arbol' handled earlier)

  // Fallback: specific messages for algorithm-related names
  if (n.contains('algoritmo') && n.contains('busqueda')) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Submódulo de Algoritmos de Búsqueda próximamente'),
      backgroundColor: Color(0xFFAB47BC),
    ));
    return;
  }

  if (n.contains('ordenamiento')) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Submódulo de Algoritmos de Ordenamiento próximamente'),
      backgroundColor: Color(0xFFAB47BC),
    ));
    return;
  }

  if (n.contains('aritmetica') && n.contains('algoritmo')) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Submódulo de Algoritmos de Aritmética próximamente'),
      backgroundColor: Color(0xFFAB47BC),
    ));
    return;
  }

  // Generic fallback
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text('Submódulo "$title" aún no disponible'),
    duration: const Duration(seconds: 2),
    backgroundColor: const Color(0xFFAB47BC),
  ));
}

// Tarjeta de submódulo estilo "módulo" simple
class _SubmoduleCard extends StatelessWidget {
  final int index;
  final String raw; // 'Título: descripción breve'
  final VoidCallback? onTap;
  const _SubmoduleCard({required this.index, required this.raw, this.onTap});

  @override
  Widget build(BuildContext context) {
    String title = raw;
    String? desc;
    final sep = raw.indexOf(':');
    if (sep != -1 && sep < raw.length - 1) {
      title = raw.substring(0, sep).trim();
      desc = raw.substring(sep + 1).trim();
      if (desc.isEmpty) desc = null;
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFAB47BC).withOpacity(.25)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFAB47BC).withOpacity(.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text('$index',
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFAB47BC))),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    if (desc != null) ...[
                      const SizedBox(height: 3),
                      Text(desc,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.white70)),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.white54, size: 20),
            ]),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Data structures
// ------------------------------------------------------------
class _NumericCategory {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> submodules;
  final String? description;

  const _NumericCategory(this.title, this.subtitle, this.icon, this.submodules,
      {this.description});
}

final List<_NumericCategory> _categories = [
  const _NumericCategory(
    'Fundamentos Matemáticos',
    'Aritmética, álgebra básica y teoría de números',
    Icons.calculate,
    [
      'Aritmética Básica: operaciones fundamentales, MCD, MCM, números primos',
      'Matemática Discreta: conjuntos, relaciones, funciones, combinatoria',
      'Lógica Matemática: proposiciones, inferencias, demostraciones',
      'Sistemas Numéricos: binario, octal, hexadecimal, conversiones',
    ],
    description:
        'Explora los pilares matemáticos esenciales para la programación: desde operaciones aritméticas hasta lógica formal. Cada submódulo incluye teoría, ejercicios prácticos y evaluaciones.',
  ),
  const _NumericCategory(
    'Estructuras Matemáticas & Algorítmicas',
    'Teoría de números, álgebra computacional, grafos, probabilidad y estadística',
    Icons.account_tree,
    [
      'Teoría de Números para Programación: divisibilidad, MCD, MCM, primos, cribas, congruencias, aritmética modular, aplicaciones en criptografía y hashing',
      'Matrices y Vectores: operaciones básicas, determinantes, inversas, aplicaciones en gráficos y memoria',
      'Grafos y Teoría de Grafos (introductorio): vértices, aristas, tipos de grafos, recorridos BFS/DFS, árboles',
      'Probabilidad y Estadística Básica: eventos, espacio muestral, probabilidad condicional, distribuciones discretas, media, varianza, uso en algoritmos',
    ],
    description:
        'Estructuras y herramientas matemáticas clave para algoritmos: teoría de números, álgebra lineal, grafos y estadística aplicada.',
  ),
  const _NumericCategory(
    'Estructuras de Datos (Enfocadas en Matemática)',
    'Arreglos, listas, pilas, colas, conjuntos, mapas y árboles aplicados a problemas matemáticos',
    Icons.timeline,
    [
      'Arreglos (Arrays) y Strings: Representación en memoria. Acceso aleatorio vs secuencial. Operaciones comunes (búsqueda, ordenamiento simple).',
      'Listas, Pilas y Colas: Conceptos, usos y complejidades. Aplicación en expresiones matemáticas (notación postfija). Recursividad y pila de ejecución.',
      'Conjuntos y Mapas (Sets & HashMaps): Operaciones de conjuntos. Tablas hash (conceptual). Colisiones y resolución.',
      'Árboles: Árbol binario y binario de búsqueda. Recorridos (preorden, inorden, postorden). Aplicación en expresiones aritméticas.',
    ],
    description:
        'Estudia las estructuras de datos fundamentales y su aplicación en la resolución de problemas matemáticos y computacionales. Incluye teoría, ejercicios y aplicaciones prácticas.',
  ),
  const _NumericCategory(
    'Algoritmos Numéricos',
    'Algoritmos fundamentales para búsqueda, ordenamiento, aritmética y matrices',
    Icons.tune,
    [
      'Algoritmos de Búsqueda: lineal, binaria.',
      'Algoritmos de Ordenamiento: burbuja, inserción, selección, merge, quick.',
      'Algoritmos de Aritmética: potencias rápidas, Euclides para MCD.',
      'Algoritmos sobre Matrices: multiplicación, transposición.',
      'Algoritmos Recursivos Matemáticos: factorial, Fibonacci, torres de Hanói.',
    ],
    description:
        'Estudia y aplica algoritmos esenciales para resolver problemas numéricos: búsqueda, ordenamiento, aritmética eficiente, operaciones con matrices y recursividad matemática.',
  ),
];
