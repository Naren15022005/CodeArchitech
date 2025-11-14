import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';
import 'module_detail_screen.dart';

class World1FundamentalsScreen extends StatefulWidget {
  const World1FundamentalsScreen({super.key});

  @override
  State<World1FundamentalsScreen> createState() =>
      _World1FundamentalsScreenState();
}

class _World1FundamentalsScreenState extends State<World1FundamentalsScreen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(1, '1.1 — Lógica y Pensamiento Computacional', 25,
        intro:
            'Domina los 4 pilares del pensamiento computacional: descomposición, patrones, abstracción y algoritmos. Traduce pseudocódigo a código real y resuelve acertijos lógicos.',
        topics: [
          'Descomposición de problemas complejos',
          'Reconocimiento de patrones',
          'Abstracción y generalización',
          'Operadores lógicos y relacionales',
          'Traducción pseudocódigo → código',
          'Acertijos lógicos con programación',
        ]),
    _ModuleSpec(2, '1.2 — Fundamentos de Programación', 40,
        intro:
            'Comprende qué es un programa, cómo se ejecuta y cómo se representan datos y operaciones. Diferencia entre sintaxis (forma) y semántica (significado).',
        topics: [
          'Lenguajes: compilados vs. interpretados',
          'Algoritmos (definición y características)',
          'Sintaxis vs. semántica',
          'Variables y constantes',
          'Tipos de datos: int, double, bool, string',
        ]),
    _ModuleSpec(3, '1.3 — Control de Flujo', 45,
        intro:
            'Controla el orden de ejecución con condicionales y bucles. Reconoce cuándo usar iteración vs. recursión para resolver problemas.',
        topics: [
          'Condicionales: if, else, switch',
          'Bucles: for, while, do-while',
          'Recursividad (introducción)',
        ]),
    _ModuleSpec(4, '1.4 — Funciones y Modularidad', 45,
        intro:
            'Aprende a crear funciones reutilizables, entiende el scope de variables y la diferencia entre funciones puras e impuras. Inicia la modularización del código.',
        topics: [
          'Declaración y llamada de funciones',
          'Parámetros y valores de retorno',
          'Alcance de variables (scope local/global)',
          'Funciones puras vs. impuras',
          'Modularización inicial (separar funciones en archivos)',
        ]),
    _ModuleSpec(5, '1.5 — Estructuras de Datos Simples', 40,
        intro:
            'Domina las estructuras fundamentales: arrays, strings y objetos. Aprende métodos esenciales y crea proyectos prácticos como una agenda de contactos.',
        topics: [
          'Arrays: creación, acceso, modificación',
          'Métodos fundamentales: push, pop, map, filter',
          'Strings: manipulación y métodos',
          'Objetos: propiedades clave-valor',
          'Ejercicios prácticos: agenda, lista de compras',
          'Buenas prácticas con estructuras de datos',
        ]),
    _ModuleSpec(6, '1.6 — Manejo de Errores y Debugging', 45,
        intro:
            'Aprende a identificar, diagnosticar y corregir errores sistemáticamente. Domina las herramientas de debugging y desarrolla estrategias efectivas para resolver problemas.',
        topics: [
          'Tipos de errores: sintaxis, lógica, runtime',
          'Lectura de mensajes de error y stack traces',
          'Debugging paso a paso con breakpoints',
          'Estrategia: hipótesis → prueba → corrección',
          'Herramientas: console.log, debugger, DevTools',
          'Prevención de errores y programación defensiva',
        ]),
    _ModuleSpec(7, '1.7 — Testing Básico', 50,
        intro:
            'Comprende la importancia del testing en programación. Aprende a escribir pruebas unitarias efectivas utilizando el patrón AAA y frameworks básicos para validar el comportamiento de tu código.',
        topics: [
          '¿Qué es un test y por qué importa?',
          'Tipos de pruebas: unitarias, integración, sistema',
          'Patrón AAA: Arrange-Act-Assert',
          'Frameworks básicos: Jest, PHPUnit, unittest',
          'Escribir tests para funciones simples',
          'Casos de prueba y cobertura básica',
          'Testing como documentación viviente',
        ]),
    _ModuleSpec(8, '1.8 — Git Práctico (Workflow Inicial)', 50,
        intro:
            'Domina los fundamentos de Git para el control de versiones. Aprende el flujo básico de trabajo: inicializar repositorios, hacer commits, trabajar con ramas y gestionar tu código fuente de manera profesional.',
        topics: [
          'Inicializar un repositorio con git init',
          'Comandos esenciales: add, commit, status, log',
          'Uso de ramas básicas: branch, checkout, merge',
          'Flujo de trabajo: crear rama → cambios → mergear',
          'Buenas prácticas para mensajes de commit',
          'Resolución de problemas comunes',
          'Ejercicio práctico: proyecto completo con Git',
        ]),
    _ModuleSpec(9, '1.9 — Ingeniería y Arquitectura (Base)', 55,
        intro:
            'Aprende los principios fundamentales de la ingeniería de software. Domina el Principio de Responsabilidad Única, entiende la diferencia entre código organizado y desorganizado, y aplica la separación de lógica y presentación.',
        topics: [
          'Principios de Responsabilidad Única (SRP) a nivel función',
          'Scripts largos vs. módulos organizados',
          'Introducción a cohesión y acoplamiento',
          'Separación de lógica de negocio y presentación',
          'Refactoring práctico de código problemático',
          'Testabilidad y mantenibilidad del código',
          'Ejercicios de reorganización de código',
        ]),
    _ModuleSpec(10, '1.10 — Buenas Prácticas y Clean Code (nivel básico)', 60,
        intro:
            'Domina las buenas prácticas fundamentales para escribir código profesional. Aprende convenciones de nombres, elimina duplicación con DRY, equilibra comentarios y código autoexplicativo, y usa herramientas modernas como linters y formateadores.',
        topics: [
          'Convenciones de nombres: camelCase, snake_case, kebab-case',
          'Principio DRY: Don\'t Repeat Yourself',
          'Código comentado vs. código autoexplicativo',
          'Uso de linters: ESLint, PHPCS, Pylint',
          'Formateadores automáticos: Prettier, Black, PHP-CS-Fixer',
          'Configuración de herramientas en proyectos',
          'Ejercicio práctico: refactoring a Clean Code',
        ]),
  ];

  final List<_PracticeSpec> _warmups = const [
    _PracticeSpec('world1:warmup:r1',
        'Resolver 3 acertijos lógicos con condicionales', 12),
    _PracticeSpec('world1:warmup:r2',
        'Pseudocódigo: lista de compras (añadir/quitar)', 12),
    _PracticeSpec('world1:warmup:r3',
        'Documentar brevemente una app con los conceptos vistos', 16),
  ];

  final List<_PracticeSpec> _miniProjects = const [
    _PracticeSpec(
        'world1:project:calculator', 'Mini-Proyecto 1: Calculadora CLI', 25),
    _PracticeSpec(
        'world1:project:guessing', 'Mini-Proyecto 2: Juego de Adivinanza', 25),
    _PracticeSpec(
        'world1:project:crud', 'Mini-Proyecto 3: CRUD Simple en Memoria', 30),
    _PracticeSpec('world1:project:validator',
        'Mini-Proyecto 4: Validador de Contraseñas', 20),
  ];

  String _practiceId(int idx) => 'world1:m$idx:practice';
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
        await Future.delayed(const Duration(milliseconds: 250));
        if (!mounted) return;
        _openModule(next.first);
      }
    }
  }

  Future<void> _completeWarmup(_PracticeSpec p) async {
    if (_isWarmupDone(p.id)) return;
    final challenge = Challenge(
      id: p.id,
      title: 'Práctica Mundo 1 — ${p.title}',
      type: ChallengeType.mcq,
      difficulty: 1,
      baseXp: p.xp,
      tags: ['world1', 'warmup'],
      statement: p.title,
    );
    AppState().registerAttempt(challenge: challenge, correctness: 1.0);
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('+${p.xp} XP por práctica de mundo 1')),
    );
  }

  Future<void> _completeBoss() async {
    if (_modulesCompleted != _modules.length) return;
    final challenge = Challenge(
      id: 'world1:boss:guardians',
      title: 'Boss Final — El Guardián del Bosque',
      type: ChallengeType.project,
      difficulty: 3,
      baseXp: 300,
      tags: ['world1', 'boss'],
      statement:
          'Crea un Gestor de Biblioteca completo que integre todos los conocimientos del Mundo 1: variables, funciones, control de flujo, modularidad y buenas prácticas. Sistema con libros, usuarios y préstamos.',
    );
    AppState().registerAttempt(challenge: challenge, correctness: 1.0);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text(
              '¡Boss Final completado! El Guardián del Bosque ha sido derrotado. +300 XP')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Mundo 1 — Bosque Lógico'),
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
                  colors: [Color(0xFF388E3C), Color(0xFF66BB6A)],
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
                    '🌲 Bosque Lógico',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Fundamentos',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Base sólida de pensamiento lógico y fundamentos de programación. Aquí se construyen las raíces para avanzar a mundos más complejos.',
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
                        'Progreso: $_modulesCompleted/${_modules.length}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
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

            const SizedBox(height: 20),

            // Warmups section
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
                        'Retos de Práctica',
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
                    'Ejercicios de refuerzo antes de la misión final.',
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

            // Mini-Projects section (only visible if all modules completed)
            if (_modulesCompleted == _modules.length) ...[
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.withOpacity(0.3)),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.code, color: Colors.blue, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Mini-Proyectos Integradores',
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
                      'Aplica todos los conocimientos del Mundo 1 en proyectos prácticos.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (int i = 0; i < _miniProjects.length; i++) ...[
                      _warmupCard(_miniProjects[
                          i]), // Reusing _warmupCard for consistency
                      if (i < _miniProjects.length - 1)
                        const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],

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
                        'Boss Final — El Guardián del Bosque',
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
                        ? 'Crea un Gestor de Biblioteca completo que integre todos los conocimientos. ¡Derrota al Guardián del Bosque!'
                        : 'Completa todos los módulos para desbloquear el Boss Final.',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _modulesCompleted == _modules.length
                        ? _completeBoss
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Iniciar Misión (300 XP)'),
                  ),
                ],
              ),
            ),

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
                          color: Color(0xFF66BB6A), size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Filosofía de los Fundamentos',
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
                    '"En el bosque de la lógica, cada árbol es un concepto y cada sendero un algoritmo. '
                    'El programador aprende a navegar con precisión y propósito."',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Los fundamentos son eternos. Domina la lógica, el control de flujo y las estructuras '
                    'básicas, y tendrás las herramientas para construir cualquier programa.',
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

  Widget _moduleCard(_ModuleSpec m) {
    final isDone = _isModuleDone(m.index);
    const isUnlocked = true; // Todos los módulos desbloqueados

    return Container(
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFF1B5E20) : const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? const Color(0xFF66BB6A)
              : const Color(0xFF66BB6A).withOpacity(0.3),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: isUnlocked ? () => _openModule(m) : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isDone
                        ? const Color(0xFF66BB6A)
                        : isUnlocked
                            ? const Color(0xFF66BB6A).withOpacity(0.2)
                            : Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: isDone
                        ? const Icon(Icons.check, color: Colors.white, size: 24)
                        : Text(
                            '${m.index}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: isUnlocked
                                  ? const Color(0xFF66BB6A)
                                  : Colors.grey,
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
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isUnlocked ? Colors.white : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m.intro,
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
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF66BB6A).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '+${m.xp} XP',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF66BB6A),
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

  Widget _warmupCard(_PracticeSpec p) {
    final isDone = _isWarmupDone(p.id);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDone ? Colors.orange : Colors.orange.withOpacity(0.3),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: isDone ? null : () => _completeWarmup(p),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Status icon
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color:
                        isDone ? Colors.orange : Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    isDone ? Icons.check : Icons.fitness_center,
                    color: isDone ? Colors.white : Colors.orange,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),

                // Content
                Expanded(
                  child: Text(
                    p.title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),

                // XP badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${p.xp} XP',
                    style: const TextStyle(
                      fontSize: 10,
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
  final List<String>? topics;
  const _ModuleSpec(this.index, this.title, this.xp,
      {required this.intro, this.topics});
}

class _PracticeSpec {
  final String id;
  final String title;
  final int xp;
  const _PracticeSpec(this.id, this.title, this.xp);
}
