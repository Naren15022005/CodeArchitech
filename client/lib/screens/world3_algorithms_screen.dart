import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';
import 'module_detail_screen.dart';

class World3AlgorithmsScreen extends StatefulWidget {
  const World3AlgorithmsScreen({super.key});

  @override
  State<World3AlgorithmsScreen> createState() => _World3AlgorithmsScreenState();
}

class _World3AlgorithmsScreenState extends State<World3AlgorithmsScreen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(1, '3.1 — Análisis de Algoritmos', 25,
        intro:
            'Comprende cómo medir la eficiencia de algoritmos usando notación Big O y análisis de complejidad temporal y espacial.',
        topics: [
          'Notación Big O (O, Ω, Θ)',
          'Complejidad temporal y espacial',
          'Casos: mejor, promedio, peor',
          'Análisis de bucles anidados',
          'Comparación de algoritmos',
        ]),
    _ModuleSpec(2, '3.2 — Algoritmos de Ordenamiento', 35,
        intro:
            'Domina los algoritmos fundamentales de ordenamiento: bubble sort, insertion sort, merge sort y quick sort.',
        topics: [
          'Bubble Sort (O(n²))',
          'Insertion Sort (O(n²))',
          'Merge Sort (O(n log n))',
          'Quick Sort (O(n log n))',
          'Comparación y casos de uso',
        ]),
    _ModuleSpec(3, '3.3 — Algoritmos de Búsqueda', 30,
        intro:
            'Aprende técnicas de búsqueda eficientes: búsqueda lineal, binaria y métodos de hash.',
        topics: [
          'Búsqueda lineal (O(n))',
          'Búsqueda binaria (O(log n))',
          'Tablas hash básicas',
          'Búsqueda en arrays 2D',
          'Optimizaciones comunes',
        ]),
    _ModuleSpec(4, '3.4 — Estructuras de Datos: Arrays y Listas', 30,
        intro:
            'Domina arrays dinámicos, listas enlazadas y sus operaciones fundamentales.',
        topics: [
          'Arrays dinámicos',
          'Listas enlazadas simples',
          'Listas doblemente enlazadas',
          'Operaciones: insertar, eliminar, buscar',
          'Ventajas y desventajas',
        ]),
    _ModuleSpec(5, '3.5 — Pilas y Colas', 25,
        intro:
            'Comprende las estructuras LIFO (pilas) y FIFO (colas) y sus aplicaciones prácticas.',
        topics: [
          'Concepto LIFO y FIFO',
          'Implementación de pilas',
          'Implementación de colas',
          'Casos de uso prácticos',
          'Colas de prioridad',
        ]),
    _ModuleSpec(6, '3.6 — Recursión y Backtracking', 40,
        intro:
            'Domina la recursión como técnica fundamental y aprende backtracking para resolver problemas complejos.',
        topics: [
          'Casos base y casos recursivos',
          'Recursión vs. iteración',
          'Fibonacci, factorial, torres de Hanoi',
          'Introducción al backtracking',
          'Laberintos y N-Queens',
        ]),
    _ModuleSpec(7, '3.7 — Árboles Binarios', 35,
        intro:
            'Aprende sobre árboles binarios, recorridos y operaciones básicas en estructuras jerárquicas.',
        topics: [
          'Conceptos: nodo, raíz, hojas',
          'Árboles binarios de búsqueda',
          'Recorridos: inorden, preorden, postorden',
          'Inserción y eliminación',
          'Balanceo básico',
        ]),
    _ModuleSpec(8, '3.8 — Matemáticas Discretas para Programadores', 30,
        intro:
            'Fundamentos matemáticos esenciales: combinatoria, probabilidad y teoría de números.',
        topics: [
          'Combinaciones y permutaciones',
          'Principio de inclusión-exclusión',
          'Probabilidad básica',
          'Números primos y factorización',
          'Aritmética modular',
        ]),
    _ModuleSpec(9, '3.9 — Grafos (Introducción)', 40,
        intro:
            'Introducción a la teoría de grafos: representación, recorridos BFS y DFS.',
        topics: [
          'Definición: vértices y aristas',
          'Representación: matrices y listas',
          'Búsqueda en anchura (BFS)',
          'Búsqueda en profundidad (DFS)',
          'Aplicaciones básicas',
        ]),
    _ModuleSpec(10, '3.10 — Programación Dinámica (Básica)', 45,
        intro:
            'Aprende los principios de programación dinámica para optimizar algoritmos recursivos.',
        topics: [
          'Principio de optimalidad',
          'Memoización vs. tabulación',
          'Fibonacci con DP',
          'Problema de la mochila',
          'Subsecuencias comunes',
        ]),
  ];

  String _practiceId(int idx) => 'world3:m$idx:practice';

  bool _isPracticeDone(int idx) {
    final id = _practiceId(idx);
    return AppState().attempts[id]?.any((a) => a.attempt.completed) ?? false;
  }

  bool _isModuleUnlocked(int idx) {
    return true; // All modules unlocked for development
  }

  int get _modulesCompleted =>
      _modules.where((m) => _isPracticeDone(m.index)).length;
  double get _modulesPct =>
      _modules.isEmpty ? 0 : _modulesCompleted / _modules.length;

  Future<void> _openModule(_ModuleSpec m) async {
    final id = _practiceId(m.index);
    final passed = await Navigator.of(context).push<bool>(MaterialPageRoute(
      builder: (_) => ModuleDetailScreen(
        moduleId: id,
        title: 'M${m.index} — ${m.title}',
        xp: m.xp,
        intro: m.intro,
        topics: m.topics,
      ),
    ));
    if (passed == true) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Módulo ${m.index} validado (+${m.xp} XP)')),
      );
    }
  }

  void _completeBoss() async {
    const bossId = 'world3:boss:guardian';
    final result = AppState().registerAttempt(
      challenge: Challenge.fromMap({
        'id': bossId,
        'title': 'Boss Final — El Guardián del Laberinto',
        'type': 'project',
        'difficulty': 5,
        'baseXp': 250,
        'tags': ['algorithms', 'data-structures'],
        'statement':
            'Resuelve el Gran Laberinto Numérico usando todas las técnicas aprendidas: algoritmos de búsqueda, estructuras de datos y programación dinámica.'
      }),
      correctness: 1.0,
    );
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Boss completado: +${result.xpAwarded} XP')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Mundo 3 — Laberinto Numérico'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header Section with Gradient
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7B1FA2), Color(0xFFAB47BC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Colors.white24,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.auto_graph,
                            color: Colors.white, size: 32),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Laberinto Numérico',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Progreso: $_modulesCompleted/${_modules.length} módulos',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: _modulesPct,
                    backgroundColor: Colors.white24,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Objective Section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(16),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.emoji_objects, color: Colors.amber, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Objetivo del Mundo 3',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Dominar algoritmos fundamentales, estructuras de datos esenciales y matemáticas discretas para resolver problemas computacionales complejos de manera eficiente.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Modules List
            ...List.generate(_modules.length, (index) {
              final module = _modules[index];
              final isCompleted = _isPracticeDone(module.index);
              final isUnlocked = _isModuleUnlocked(module.index);

              return Column(
                children: [
                  _moduleCard(module, isCompleted, isUnlocked),
                  if (index < _modules.length - 1) const SizedBox(height: 12),
                ],
              );
            }),

            const SizedBox(height: 24),

            // Boss Final Section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.purple.withOpacity(0.3)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.auto_graph, color: Colors.purple, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Boss Final — El Guardián del Laberinto',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Resuelve el Gran Laberinto Numérico usando todas las técnicas aprendidas: algoritmos de búsqueda, estructuras de datos y programación dinámica.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _completeBoss(),
                      icon: const Icon(Icons.auto_graph),
                      label: const Text('Enfrentar Boss Final (+250 XP)'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _moduleCard(_ModuleSpec module, bool isCompleted, bool isUnlocked) {
    return Container(
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFF4A148C) : const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted
              ? const Color(0xFFAB47BC)
              : const Color(0xFFAB47BC).withOpacity(0.3),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: isUnlocked ? () => _openModule(module) : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? const Color(0xFFAB47BC)
                        : isUnlocked
                            ? const Color(0xFFAB47BC).withOpacity(0.2)
                            : const Color(0xFF424242),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(Icons.check, color: Colors.white, size: 24)
                        : isUnlocked
                            ? Text(
                                '${module.index}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFAB47BC),
                                ),
                              )
                            : const Icon(Icons.lock,
                                color: Colors.white54, size: 24),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        module.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        module.intro,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white70,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFAB47BC).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '+${module.xp} XP',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFAB47BC),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModuleSpec {
  final int index;
  final String title;
  final int xp;
  final String intro;
  final List<String> topics;

  const _ModuleSpec(this.index, this.title, this.xp,
      {required this.intro, this.topics = const []});
}
