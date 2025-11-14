import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'module_detail_screen.dart';

class _ModuleSpec {
  final int index;
  final String title;
  final int xp;
  final String intro;
  final List<String> topics;

  const _ModuleSpec(this.index, this.title, this.xp,
      {required this.intro, required this.topics});
}

/// Mundo 3 — Laberinto Numérico
class World3NumericScreen extends StatefulWidget {
  const World3NumericScreen({super.key});
  @override
  State<World3NumericScreen> createState() => _World3NumericScreenState();
}

class _World3NumericScreenState extends State<World3NumericScreen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(1, '3.1 — Aritmética Básica', 30,
        intro:
            'Domina operaciones fundamentales, algoritmos de MCD/MCM, y propiedades de números primos. Base esencial para matemáticas avanzadas.',
        topics: [
          'Operaciones básicas: suma, resta, multiplicación, división',
          'Algoritmo de Euclides para MCD',
          'Cálculo de MCM usando MCD',
          'Números primos y factorización',
          'División con resto y algoritmo de división',
          'Propiedades de la aritmética modular',
        ]),
    _ModuleSpec(2, '3.2 — Matemática Discreta', 35,
        intro:
            'Explora conjuntos, relaciones, funciones y estructuras discretas. Fundamento teórico para algoritmos y estructuras de datos.',
        topics: [
          'Teoría de conjuntos: operaciones y propiedades',
          'Relaciones: reflexiva, simétrica, transitiva',
          'Funciones: inyectiva, sobreyectiva, biyectiva',
          'Combinatoria básica: permutaciones y combinaciones',
          'Grafos: representación y propiedades básicas',
          'Lógica proposicional y tablas de verdad',
        ]),
    _ModuleSpec(3, '3.3 — Lógica Matemática', 32,
        intro:
            'Aplica lógica formal, inferencias y demostraciones. Desarrolla rigor matemático para validar algoritmos y estructuras.',
        topics: [
          'Proposiciones y conectivos lógicos',
          'Tablas de verdad y equivalencias',
          'Métodos de demostración: directa, contraposición, contradicción',
          'Inducción matemática',
          'Lógica de predicados y cuantificadores',
          'Álgebra booleana aplicada',
        ]),
    _ModuleSpec(4, '3.4 — Sistemas Numéricos', 28,
        intro:
            'Comprende representaciones numéricas en diferentes bases. Esencial para sistemas computacionales y optimización de algoritmos.',
        topics: [
          'Sistemas de numeración: binario, octal, hexadecimal',
          'Conversiones entre bases numéricas',
          'Aritmética binaria y complemento a dos',
          'Representación de números reales en punto flotante',
          'Códigos de detección y corrección de errores',
          'Aplicaciones en arquitectura de computadores',
        ]),
  ];

  String _practiceId(int moduleIndex) => 'world3:m$moduleIndex:practice';

  bool _isModuleDone(int index) {
    final id = _practiceId(index);
    return AppState().attempts[id]?.any((a) => a.attempt.completed) ?? false;
  }

  int get _modulesCompleted =>
      _modules.where((m) => _isModuleDone(m.index)).length;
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
      // Auto-avanza al siguiente módulo pendiente
      final next = _modules
          .where((s) => s.index > m.index && !_isModuleDone(s.index))
          .toList();
      if (next.isNotEmpty) {
        await Future.delayed(const Duration(milliseconds: 250));
        if (!mounted) return;
        _openModule(next.first);
      }
    }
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Container(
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
                const Text(
                  'Laberinto Numérico',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Explora fundamentos matemáticos, lógica y estructuras numéricas. Domina las bases teóricas esenciales para algoritmos avanzados.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 16),
                // Progress bar
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: _modulesPct,
                        backgroundColor: Colors.white24,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${(_modulesPct * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Módulos de aprendizaje',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),

          // Modules list
          for (int i = 0; i < _modules.length; i++) ...[
            _moduleCard(_modules[i]),
            if (i < _modules.length - 1) const SizedBox(height: 12),
          ],

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _moduleCard(_ModuleSpec module) {
    final isDone = _isModuleDone(module.index);
    final canStart = module.index == 1 || _isModuleDone(module.index - 1);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? Colors.green.withOpacity(0.5)
              : canStart
                  ? const Color(0xFFAB47BC).withOpacity(0.5)
                  : Colors.white12,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: canStart ? () => _openModule(module) : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Status icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isDone
                        ? Colors.green
                        : canStart
                            ? const Color(0xFFAB47BC)
                            : Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isDone
                        ? Icons.check
                        : canStart
                            ? Icons.play_arrow
                            : Icons.lock,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        module.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: canStart ? Colors.white : Colors.white54,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        module.intro,
                        style: TextStyle(
                          fontSize: 13,
                          color: canStart ? Colors.white70 : Colors.white38,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // XP badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFAB47BC).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${module.xp} XP',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFAB47BC),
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
