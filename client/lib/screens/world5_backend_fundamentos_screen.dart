import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'module_detail_screen.dart';

class World5BackendFundamentosScreen extends StatefulWidget {
  const World5BackendFundamentosScreen({super.key});

  @override
  State<World5BackendFundamentosScreen> createState() =>
      _World5BackendFundamentosScreenState();
}

class _World5BackendFundamentosScreenState
    extends State<World5BackendFundamentosScreen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(
      1,
      '5.1 — Fundamentos del Backend',
      40,
      intro:
          'Fundamentos: HTTP, APIs, sesiones, REST vs GraphQL, WebSockets y arquitectura.',
      topics: [
        'Qué es el Backend',
        'Cliente, Servidor y APIs',
        'HTTP y métodos',
        'REST vs GraphQL',
        'WebSockets',
        'Arquitectura del Backend'
      ],
    ),
    _ModuleSpec(
      2,
      '5.2 — Lenguajes y Frameworks Backend',
      35,
      intro:
          'Lenguajes populares, frameworks clave y buenas prácticas: modularidad, middleware y manejo de errores.',
      topics: [
        'Lenguajes Backend populares',
        'Frameworks principales',
        'Middlewares',
        'Manejo de errores',
        'Modularidad'
      ],
    ),
    _ModuleSpec(
      3,
      '5.3 — Persistencia y Bases de Datos',
      45,
      intro:
          'Fundamentos de persistencia: SQL vs NoSQL, transacciones, índices, diseño y buenas prácticas para almacenar datos.',
      topics: [
        'Bases de datos relacionales',
        'NoSQL vs SQL',
        'Transacciones',
        'Índices y optimización',
        'Diseño de esquemas'
      ],
    ),
    _ModuleSpec(
      4,
      '5.4 — ORM & Herramientas de Conexión',
      30,
      intro:
          'ORMs, drivers y herramientas para conectar tu backend con bases de datos, migraciones y prácticas de seeds.',
      topics: [
        'Object-Relational Mapping',
        'Drivers de bases de datos',
        'Migraciones',
        'Seeds y datos iniciales',
        'Connection pooling'
      ],
    ),
    _ModuleSpec(
      5,
      '5.5 — Seguridad y Autenticación',
      40,
      intro:
          'Autenticación, autorización, gestión de sesiones, tokens y prácticas de seguridad para proteger aplicaciones y bases de datos.',
      topics: [
        'Autenticación vs Autorización',
        'JWT y tokens',
        'Gestión de sesiones',
        'Prácticas de seguridad',
        'OAuth y proveedores externos'
      ],
    ),
  ];

  final _ModuleSpec _bossModule = const _ModuleSpec(
    6,
    '⚔️ Boss Final — API Completa con Autenticación',
    150,
    intro:
        '¡El desafío supremo del backend! Construye una API REST completa con autenticación JWT, base de datos, tests y deployment.',
    topics: [
      'API REST completa',
      'Autenticación JWT',
      'Base de datos relacional',
      'Testing integral',
      'Documentación Swagger',
      'Deployment en producción',
    ],
  );

  String _practiceId(int idx) => 'world5:m$idx:practice';
  String get _bossId => 'world5:boss:practice';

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
          title: _bossModule.title,
          xp: _bossModule.xp,
          intro: _bossModule.intro,
          topics: _bossModule.topics,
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
        title: const Text('Mundo 5 — Minas de la Persistencia'),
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
                  colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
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
                    '⛏️ Minas de la Persistencia',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Backend & Bases de Datos',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Aprende a diseñar APIs, manejar estado y construir servicios fiables y escalables.',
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

            const SizedBox(height: 24),

            const Text(
              'Módulos de aprendizaje',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Modules list
            for (final module in _modules) _moduleCard(module),

            const SizedBox(height: 24),

            // Boss Challenge Section
            const Text(
              '⚔️ Boss Challenge',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _bossCard(),
          ],
        ),
      ),
    );
  }

  Widget _moduleCard(_ModuleSpec m) {
    final isDone = _isPracticeDone(m.index);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFF4A148C) : const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? const Color.fromARGB(255, 94, 36, 170)
              : const Color.fromARGB(255, 94, 36, 170).withOpacity(0.3),
          width: 2, // Añadiendo ancho del borde para hacer más visible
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
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isDone
                        ? const Color(0xFF8E24AA)
                        : const Color(0xFF8E24AA).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: isDone
                        ? const Icon(Icons.check, color: Colors.white, size: 24)
                        : Text(
                            '${m.index}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8E24AA),
                            ),
                          ),
                  ),
                ),
                const SizedBox(width: 16),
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
                    color: const Color(0xFF8E24AA).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '+${m.xp} XP',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF8E24AA),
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

  Widget _bossCard() {
    final isDone = _isBossDone;
    final allModulesComplete = _completedCount == _modules.length;

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4A0E4E), Color(0xFF6A1B9A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDone
              ? const Color(0xFFFFD700)
              : allModulesComplete
                  ? const Color(0xFF8E24AA)
                  : Colors.white24,
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: allModulesComplete ? _openBoss : null,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: isDone
                            ? const Color(0xFFFFD700)
                            : allModulesComplete
                                ? const Color(0xFF8E24AA)
                                : const Color(0xFF8E24AA).withOpacity(0.3),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: isDone
                            ? const Icon(Icons.emoji_events,
                                color: Color(0xFF4A0E4E), size: 28)
                            : allModulesComplete
                                ? const Icon(Icons.shield,
                                    color: Colors.white, size: 28)
                                : const Icon(Icons.lock,
                                    color: Colors.white70, size: 24),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _bossModule.title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: allModulesComplete
                                  ? Colors.white
                                  : Colors.white54,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _bossModule.intro,
                            style: TextStyle(
                              fontSize: 13,
                              color: allModulesComplete
                                  ? Colors.white70
                                  : Colors.white38,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '+${_bossModule.xp} XP',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFFFFD700),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (!allModulesComplete)
                      const Text(
                        'Completa todos los módulos',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white54,
                          fontStyle: FontStyle.italic,
                        ),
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

  const _ModuleSpec(
    this.index,
    this.title,
    this.xp, {
    required this.intro,
    required this.topics,
  });
}
