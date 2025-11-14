import 'package:flutter/material.dart';
import 'world3_aritmetica_full.dart';
import 'world3_matematica_discreta_full.dart';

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

  Widget _header() => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Laberinto Numérico',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            SizedBox(height: 8),
            Text(
              'Explora fundamentos matemáticos, lógica, estructuras y algoritmos numéricos. Cada categoría se expandirá en submódulos interactivos.',
              style:
                  TextStyle(fontSize: 14, color: Colors.white70, height: 1.3),
            ),
          ],
        ),
      );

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
class World3CategoryDetailScreen extends StatelessWidget {
  final _NumericCategory category;
  const World3CategoryDetailScreen({super.key, required this.category});
  @override
  Widget build(BuildContext context) => Scaffold(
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
              child: Row(children: [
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

// Función de navegación para submódulos
void _navigateToSubmodule(BuildContext context, int index, String title) {
  if (index == 1 && title.toLowerCase().contains('aritmética')) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const World3AritmeticaFullScreen(),
      ),
    );
  } else if (index == 2 &&
      title.toLowerCase().contains('matemática discreta')) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const World3MatematicaDiscretaFullScreen(),
      ),
    );
  } else if (index == 3 && title.toLowerCase().contains('lógica')) {
    // TODO: Crear submódulo de Lógica Matemática
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Submódulo "$title" próximamente disponible'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFFAB47BC),
      ),
    );
  } else if (index == 4 && title.toLowerCase().contains('sistemas')) {
    // TODO: Crear submódulo de Sistemas Numéricos
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Submódulo "$title" próximamente disponible'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFFAB47BC),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Submódulo "$title" aún no disponible'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFFAB47BC),
      ),
    );
  }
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
    'Estructuras Discretas',
    'Grafos, árboles, redes y algoritmos sobre estructuras finitas',
    Icons.account_tree,
    [
      'Grafos y Recorridos: BFS, DFS, componentes conexas',
      'Árboles: binarios, AVL, heaps, aplicaciones',
      'Redes de Flujo: algoritmos de flujo máximo, caminos mínimos',
      'Teoría de la Información: codificación, entropía, compresión',
    ],
    description:
        'Domina estructuras matemáticas discretas fundamentales para algoritmos avanzados. Desde grafos básicos hasta redes complejas con aplicaciones prácticas.',
  ),
  const _NumericCategory(
    'Análisis Numérico',
    'Métodos computacionales para resolver problemas matemáticos',
    Icons.timeline,
    [
      'Interpolación y Aproximación: polinomios, splines, regresión',
      'Ecuaciones No Lineales: Newton-Raphson, bisección, punto fijo',
      'Sistemas Lineales: Gauss, LU, métodos iterativos',
      'Integración Numérica: trapecio, Simpson, Gauss-Legendre',
    ],
    description:
        'Aprende métodos numéricos para resolver problemas matemáticos computacionalmente. Esencial para simulaciones, optimización y análisis de datos.',
  ),
  const _NumericCategory(
    'Optimización',
    'Técnicas para encontrar soluciones óptimas en problemas complejos',
    Icons.tune,
    [
      'Programación Lineal: simplex, dualidad, aplicaciones',
      'Algoritmos Genéticos: selección, cruza, mutación, fitness',
      'Optimización Combinatoria: traveling salesman, knapsack',
      'Métodos Heurísticos: simulated annealing, hill climbing',
    ],
    description:
        'Explora técnicas para encontrar soluciones óptimas en problemas complejos. Desde programación lineal hasta metaheurísticas modernas.',
  ),
];
