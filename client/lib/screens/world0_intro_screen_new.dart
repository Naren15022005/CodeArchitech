import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';
import 'module_detail_screen.dart';

class World0IntroScreen extends StatefulWidget {
  const World0IntroScreen({super.key});

  @override
  State<World0IntroScreen> createState() => _World0IntroScreenState();
}

class _World0IntroScreenState extends State<World0IntroScreen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(1, '0.1 — Bienvenida e introducción', 20,
        intro:
            'Establecerás las bases mentales y hábitos de estudio. Aprenderás a pensar como ingeniero: formular problemas, diseñar soluciones y aprender de los errores.',
        topics: [
          'Mentalidad de ingeniero y pensamiento sistémico',
          'Métodos efectivos de aprendizaje',
          'Importancia del error y la curiosidad',
        ]),
    _ModuleSpec(2, '0.2 — Pensamiento computacional & algoritmos básicos', 20,
        intro:
            'El pensamiento computacional ayuda a formular problemas de forma que un computador pueda resolverlos. Verás patrones, algoritmos simples y pasos finitos.',
        topics: [
          'Abstracción y patrones',
          'Algoritmo: pasos finitos y determinísticos',
          'Ejemplos: máximo de una lista, conteo, orden básico',
        ]),
    _ModuleSpec(3, '0.3 — Sistemas numéricos & lógica booleana', 20,
        intro:
            'Comprenderás cómo representan los computadores los números y cómo se toman decisiones con lógica booleana (verdadero/falso).',
        topics: [
          'Binario y decimal',
          'AND, OR, NOT',
          'Tablas de verdad sencillas',
        ]),
    _ModuleSpec(4, '0.4 — Conceptos básicos de programación', 30,
        intro:
            'Conocerás la anatomía de un programa: variables, tipos y operaciones. Además, qué diferencia hay entre sintaxis y semántica.',
        topics: [
          'Variables y constantes',
          'Tipos primitivos',
          'Expresiones y asignación',
        ]),
    _ModuleSpec(5, '0.5 — Herramientas y entorno (setup)', 20,
        intro:
            'Instala y configura tu entorno: editor, terminal y SDKs. Un buen setup acelera el aprendizaje y reduce fricciones.',
        topics: [
          'VS Code y extensiones',
          'Terminal y rutas',
          'SDK/Runtime (ej. Node/Flutter) básico',
        ]),
    _ModuleSpec(6, '0.6 — Control de versiones (Git) — conceptos clave', 30,
        intro:
            'Git permite rastrear cambios, colaborar y experimentar sin miedo. Practicarás commits atómicos y ramas simples.',
        topics: [
          'Repositorio, commit y branch',
          'Mensajes de commit claros',
          'Pull/Push básicos',
        ]),
    _ModuleSpec(7, '0.7 — Testing & debugging (mentalidad)', 30,
        intro:
            'Probar y depurar son habilidades nucleares: escribirás casos simples y aprenderás a aislar fallas paso a paso.',
        topics: [
          'AAA (Arrange-Act-Assert)',
          'Logs y breakpoints',
          'Hipótesis y verificación',
        ]),
    _ModuleSpec(8, '0.8 — Fundamentos de Ingeniería & SDLC', 20,
        intro:
            'Comprende el ciclo de vida del software (SDLC), roles de equipo, entregables esenciales y cómo definir criterios de aceptación verificables.',
        topics: [
          'Las 6 fases del SDLC y roles (Dev, QA, PM)',
          'Definition of Done y entregables (README, ADR, tests)',
          'Criterios de aceptación claros y verificables',
        ]),
    _ModuleSpec(9, '0.9 — Pensamiento arquitectónico (introducción)', 20,
        intro:
            'Desarrolla visión arquitectónica para estructurar componentes, definir límites y tomar decisiones considerando mantenimiento, rendimiento y equipo.',
        topics: [
          'Separación de responsabilidades y modularidad',
          'Interfaces, acoplamiento y cohesión',
          'Evaluación de tradeoffs arquitecturales',
        ]),
    _ModuleSpec(10, '0.10 — Calidad no funcional & seguridad básica', 20,
        intro:
            'Comprende atributos de calidad no funcional (rendimiento, mantenibilidad, seguridad) y principios básicos de seguridad que todo desarrollador debe conocer.',
        topics: [
          'Atributos de calidad: rendimiento, disponibilidad',
          'Fundamentos de seguridad y validación',
          'Tradeoffs entre diferentes atributos de calidad',
        ]),
    _ModuleSpec(11, '0.11 — Documentación & revisión de código', 20,
        intro:
            'Desarrolla habilidades de comunicación técnica: escribir documentación clara y participar constructivamente en revisiones de código.',
        topics: [
          'README efectivo y documentación útil',
          'Feedback constructivo en code reviews',
          'Comunicación técnica escrita',
        ]),
  ];

  final List<_PracticeSpec> _warmups = const [
    _PracticeSpec(
        'world2:warmup:r1', 'Diseñar 3 clases con encapsulamiento básico', 15),
    _PracticeSpec('world2:warmup:r2',
        'Crear jerarquía de herencia simple con 4 clases', 15),
    _PracticeSpec(
        'world2:warmup:r3', 'Implementar polimorfismo con interfaces', 20),
  ];

  String _practiceId(int idx) => 'world0:m$idx:practice';
  bool _isModuleDone(int idx) {
    final id = _practiceId(idx);
    return AppState().attempts[id]?.any((a) => a.attempt.completed) ?? false;
  }

  bool _isWarmupDone(String id) {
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
        await Future.delayed(const Duration(milliseconds: 800));
        if (mounted) _openModule(next.first);
      }
    }
  }

  Future<void> _completeWarmup(_PracticeSpec p) async {
    if (_isWarmupDone(p.id)) return;
    final challenge = Challenge(
      id: p.id,
      title: p.title,
      type: ChallengeType.mcq,
      difficulty: 2,
      baseXp: p.xp,
      tags: ['world2', 'warmup'],
      statement: 'Ejercicio de refuerzo para el Mundo 2',
    );
    AppState().registerAttempt(challenge: challenge, correctness: 1.0);
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('+${p.xp} XP por práctica de mundo 2')),
    );
  }

  Future<void> _completeBoss() async {
    if (_modulesCompleted != _modules.length) return;
    final challenge = Challenge(
      id: 'world0:boss:architect',
      title: 'Boss Final — El Guardián de los Objetos',
      type: ChallengeType.project,
      difficulty: 4,
      baseXp: 400,
      tags: ['world2', 'boss'],
      statement:
          'Construye un sistema orientado a objetos completo: RPG Básico con personajes, enemigos, batallas e inventario. Aplica POO, herencia, polimorfismo y encapsulamiento.',
    );
    AppState().registerAttempt(challenge: challenge, correctness: 1.0);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text(
              '¡Boss Final completado! El Guardián de los Objetos ha sido derrotado. +400 XP')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Mundo 0 — Caverna del Saber'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header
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
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Colors.white24,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.account_tree,
                            color: Colors.white, size: 32),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Caverna del Saber',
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

            // Objetivo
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
                        'Objetivo del Mundo 0',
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
                    'Establecer las bases fundamentales de la programación: pensamiento computacional, herramientas esenciales y buenas prácticas que te acompañarán en todo tu viaje como desarrollador.',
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
              final isCompleted = _isModuleDone(module.index);
              const isUnlocked = true; // Todos los módulos desbloqueados

              return Column(
                children: [
                  _moduleCard(module, isCompleted, isUnlocked),
                  if (index < _modules.length - 1) const SizedBox(height: 12),
                ],
              );
            }),

            const SizedBox(height: 24),

            // Warmup section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.fitness_center,
                          color: Colors.orange, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Ejercicios de Refuerzo',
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
                    'Ejercicios de refuerzo antes del desafío final del Castillo.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (int i = 0; i < _warmups.length; i++) ...[
                    _warmupCard(_warmups[i]),
                    if (i < _warmups.length - 1) const SizedBox(height: 8),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Boss section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.local_fire_department,
                          color: Colors.red, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Boss Final — El Guardián de los Objetos',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _modulesCompleted == _modules.length
                        ? 'Construye un RPG Básico completo que integre todos los principios de POO. ¡Derrota al Guardián de los Objetos!'
                        : 'Completa todos los módulos para desbloquear el Boss Final.',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _modulesCompleted == _modules.length
                          ? _completeBoss
                          : null,
                      icon: const Icon(Icons.local_fire_department),
                      label: const Text('Enfrentar al Guardián'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: Colors.grey.shade800,
                        disabledForegroundColor: Colors.grey.shade600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _moduleCard(_ModuleSpec module, bool isCompleted, bool isUnlocked) {
    return Container(
      decoration: BoxDecoration(
        color: isCompleted
            ? const Color(0xFF1B5E20)
            : isUnlocked
                ? const Color(0xFF1E1E1E)
                : const Color(0xFF424242),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted
              ? Colors.green
              : isUnlocked
                  ? Colors.green.withOpacity(0.3)
                  : Colors.grey,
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
                        ? Colors.green
                        : isUnlocked
                            ? Colors.green.withOpacity(0.2)
                            : Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(Icons.check, color: Colors.white, size: 24)
                        : Text(
                            '${module.index}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: isUnlocked ? Colors.green : Colors.grey,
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
                        module.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isUnlocked ? Colors.white : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        module.intro,
                        style: TextStyle(
                          fontSize: 13,
                          color: isUnlocked ? Colors.white70 : Colors.grey,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '+${module.xp} XP',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (!isUnlocked) ...[
                      const SizedBox(height: 4),
                      const Icon(Icons.lock, color: Colors.grey, size: 16),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _warmupCard(_PracticeSpec practice) {
    final isDone = _isWarmupDone(practice.id);
    return Container(
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFF1B5E20) : const Color(0xFF2E2E2E),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDone ? Colors.green : Colors.orange.withOpacity(0.3),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: isDone ? null : () => _completeWarmup(practice),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(
                  isDone ? Icons.check_circle : Icons.fitness_center,
                  color: isDone ? Colors.green : Colors.orange,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    practice.title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '+${practice.xp}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.orange,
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

  const _ModuleSpec(
    this.index,
    this.title,
    this.xp, {
    required this.intro,
    required this.topics,
  });
}

class _PracticeSpec {
  final String id;
  final String title;
  final int xp;

  const _PracticeSpec(this.id, this.title, this.xp);
}
