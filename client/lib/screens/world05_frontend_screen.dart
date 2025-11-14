import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'module_detail_screen.dart';

class World05FrontendScreen extends StatefulWidget {
  const World05FrontendScreen({super.key});

  @override
  State<World05FrontendScreen> createState() => _World05FrontendScreenState();
}

class _World05FrontendScreenState extends State<World05FrontendScreen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(
      1,
      '0.5.1 — Introducción a la Web',
      15,
      intro:
          'Descubre cómo funciona Internet: cliente-servidor, navegadores, y los pilares del desarrollo web.',
      topics: [
        'Arquitectura cliente-servidor',
        'DevTools del navegador',
        'HTML + CSS + JavaScript',
        'Protocolo HTTP básico',
      ],
    ),
    _ModuleSpec(
      2,
      '0.5.2 — HTML Esencial',
      30,
      intro:
          'Domina el lenguaje de estructura web: etiquetas, atributos, y elementos fundamentales.',
      topics: [
        'Anatomía de etiquetas HTML',
        'Títulos, párrafos y texto',
        'Enlaces e imágenes',
        'Listas y formularios básicos',
        'Atributos esenciales',
      ],
    ),
    _ModuleSpec(
      3,
      '0.5.3 — CSS Esencial',
      35,
      intro:
          'Aprende a dar estilo y vida visual: selectores, colores, tipografía y el modelo de caja.',
      topics: [
        'Sintaxis y selectores CSS',
        'Colores y tipografía',
        'Box Model completo',
        'Margin, padding, border',
        'Unidades de medida',
      ],
    ),
    _ModuleSpec(
      4,
      '0.5.4 — Layout y Posicionamiento',
      40,
      intro:
          'Domina Flexbox, Grid y Position para crear layouts profesionales y responsivos.',
      topics: [
        'Display y tipos de elemento',
        'Position: static, relative, absolute',
        'Flexbox: distribución 1D',
        'CSS Grid: layouts 2D',
        'Responsive design básico',
      ],
    ),
    _ModuleSpec(
      5,
      '0.5.5 — HTML Semántico y Accesibilidad',
      25,
      intro:
          'Construye páginas accesibles y semánticamente correctas que todos puedan usar.',
      topics: [
        'Etiquetas semánticas HTML5',
        'Accesibilidad web (a11y)',
        'Formularios accesibles',
        'ARIA y navegación por teclado',
        'SEO y buenas prácticas',
      ],
    ),
  ];

  final _ModuleSpec _bossModule = const _ModuleSpec(
    6,
    '🏯 Boss Final — Landing Page Profesional',
    150,
    intro:
        '¡El desafío final! Construye una landing page completa para un producto ficticio, demostrando todo tu dominio del frontend.',
    topics: [
      'Proyecto integrador completo',
      'HTML semántico y accesible',
      'CSS responsivo (mobile-first)',
      'Formularios funcionales',
      'Navegación y UX',
      'Diseño profesional',
    ],
  );

  String _practiceId(int idx) => 'world05:m$idx:practice';
  String get _bossId => 'world05:boss:practice';

  bool _isPracticeDone(int idx) {
    final id = _practiceId(idx);
    return AppState().attempts[id]?.any((a) => a.attempt.completed) ?? false;
  }

  bool get _isBossDone {
    return AppState().attempts[_bossId]?.any((a) => a.attempt.completed) ??
        false;
  }

  int get _completedCount =>
      _modules.where((m) => _isPracticeDone(m.index)).length;
  double get _pct => _modules.isEmpty ? 0 : _completedCount / _modules.length;

  Future<void> _openModule(_ModuleSpec m) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ModuleDetailScreen(
          moduleId: _practiceId(m.index),
          title: m.title,
          xp: m.xp,
          intro: m.intro,
          topics: m.topics,
        ),
      ),
    );
    if (result == true && mounted) setState(() {});
  }

  Future<void> _openBoss() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ModuleDetailScreen(
          moduleId: _bossId,
          title: '🏯 Boss Final — Landing Page Profesional',
          xp: 150,
          intro:
              '¡El desafío final! Construye una landing page completa para un producto ficticio, demostrando todo tu dominio del frontend.',
          topics: const [
            'Proyecto integrador completo',
            'HTML semántico y accesible',
            'CSS responsivo (mobile-first)',
            'Formularios funcionales',
            'Navegación y UX',
            'Diseño profesional',
          ],
        ),
      ),
    );
    if (result == true && mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Mundo 0.5 — Aldea del Frontend'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '🏕️ Aldea del Frontend',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'HTML & CSS Fundamentales',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Aprende a dar forma visual a tus ideas. De la lógica pura a interfaces que los usuarios pueden ver y usar.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Progress bar
                  Row(
                    children: [
                      const Icon(Icons.timeline,
                          color: Colors.white70, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        'Progreso: $_completedCount/${_modules.length}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: _pct,
                          backgroundColor: Colors.white24,
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(_pct * 100).toStringAsFixed(0)}%',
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

            // Boss Challenge Section
            const Text(
              '🏯 Boss Challenge',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            _bossCard(),

            const SizedBox(height: 30),

            // Philosophy section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              padding: const EdgeInsets.all(16),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline,
                          color: Color(0xFF4CAF50), size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Filosofía del Frontend',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    '"El programador aprende a dar forma y color a sus ideas. '
                    'La lógica ya no vive solo en la mente: ahora puede plasmarse en la pantalla."',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'En esta aldea, transformarás el conocimiento abstracto de programación '
                    'en interfaces visuales que otros pueden ver, tocar y usar. '
                    'Aprenderás el lenguaje de la web: HTML para estructura, CSS para estilo.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white60,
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

  Widget _bossCard() {
    final isDone = _isBossDone;
    final allModulesComplete = _completedCount == _modules.length;

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8E24AA), Color(0xFFAB47BC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDone
              ? Colors.amber
              : allModulesComplete
                  ? Colors.amber.withOpacity(0.6)
                  : Colors.white24,
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: allModulesComplete ? () => _openBoss() : null,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: isDone
                            ? Colors.amber
                            : allModulesComplete
                                ? Colors.amber.withOpacity(0.3)
                                : Colors.white24,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Icon(
                        isDone
                            ? Icons.emoji_events
                            : allModulesComplete
                                ? Icons.shield
                                : Icons.lock,
                        color: isDone || allModulesComplete
                            ? Colors.white
                            : Colors.white54,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _bossModule.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            allModulesComplete
                                ? '¡Desbloqueado! Hora del desafío final'
                                : 'Completa todos los módulos para desbloquear',
                            style: TextStyle(
                              fontSize: 12,
                              color: allModulesComplete
                                  ? Colors.amber
                                  : Colors.white70,
                              fontWeight: allModulesComplete
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_bossModule.xp} XP',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  _bossModule.intro,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: _bossModule.topics
                      .take(4)
                      .map((topic) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              topic,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                              ),
                            ),
                          ))
                      .toList(),
                ),
                if (!allModulesComplete) ...[
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.white70, size: 16),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Completa los 5 módulos anteriores para acceder al boss challenge',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _moduleCard(_ModuleSpec m) {
    final isDone = _isPracticeDone(m.index);
    // Desbloquear todos los módulos para desarrollo

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? const Color(0xFF4CAF50)
              : const Color(0xFF4CAF50).withOpacity(0.3),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _openModule(m),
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
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFF4CAF50).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    isDone ? Icons.check : Icons.code,
                    color: isDone ? Colors.white : const Color(0xFF4CAF50),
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
                        m.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m.intro,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Topics preview
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: m.topics
                            .take(3)
                            .map((topic) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF4CAF50)
                                        .withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    topic,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Color(0xFF4CAF50),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),

                // XP and arrow
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${m.xp} XP',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.white54,
                    ),
                  ],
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
      {required this.intro, required this.topics});
}
