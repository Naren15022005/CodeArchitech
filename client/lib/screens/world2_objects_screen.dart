import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';
import 'module_detail_screen.dart';

class World2ObjectsScreen extends StatefulWidget {
  const World2ObjectsScreen({super.key});

  @override
  State<World2ObjectsScreen> createState() => _World2ObjectsScreenState();
}

class _World2ObjectsScreenState extends State<World2ObjectsScreen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(1, '2.1 — Fundamentos de la POO', 30,
        intro:
            'Domina los principios fundamentales de la Programación Orientada a Objetos. Comprende qué es la POO, por qué existe y cómo se diferencia de la programación estructurada.',
        topics: [
          '¿Qué es la POO y por qué existe?',
          'Comparación con la programación estructurada',
          'Conceptos centrales: clases, objetos, instancias, mensajes',
          'Ejemplo introductorio: modelar un "Jugador" en un juego',
          'Ventajas y desventajas de la POO',
          'Paradigmas de programación comparados',
        ]),
    _ModuleSpec(2, '2.2 — Clases y Objetos', 35,
        intro:
            'Aprende a definir clases y crear objetos. Comprende la diferencia entre atributos y métodos, constructores y la instanciación de objetos.',
        topics: [
          'Definición de una clase',
          'Atributos (estado) y métodos (comportamiento)',
          'Constructores y destructores',
          'Instanciación de objetos',
          'Métodos estáticos vs. de instancia',
          'Ciclo de vida de los objetos',
        ]),
    _ModuleSpec(3, '2.3 — Encapsulamiento', 40,
        intro:
            'Domina el principio de encapsulamiento para proteger los datos y controlar el acceso. Aprende modificadores de acceso, getters y setters.',
        topics: [
          'Modificadores de acceso: public, private, protected',
          'Getters y setters (manuales vs. automáticos)',
          'Beneficios: seguridad, ocultamiento de datos, modularidad',
          'Ejemplo: clase CuentaBancaria con encapsulamiento de saldo',
          'Principio de responsabilidad única en encapsulamiento',
        ]),
    _ModuleSpec(4, '2.4 — Abstracción', 40,
        intro:
            'Comprende la diferencia entre abstracción y encapsulamiento. Aprende sobre clases abstractas, métodos abstractos e interfaces.',
        topics: [
          'Diferencia entre abstracción y encapsulamiento',
          'Clases abstractas y métodos abstractos',
          'Interfaces: contratos de comportamiento',
          'Ejemplo práctico: Vehiculo → Auto, Moto',
          'Cuándo usar clases abstractas vs. interfaces',
        ]),
    _ModuleSpec(5, '2.5 — Herencia', 45,
        intro:
            'Domina el concepto de herencia para reutilizar código y crear jerarquías. Aprende sobrescritura de métodos y el uso de super.',
        topics: [
          'Concepto y sintaxis de herencia',
          'Sobrescritura de métodos (override)',
          'Uso de super para heredar comportamientos',
          'Jerarquías de clases y problemas comunes',
          'Herencia múltiple y el problema del diamante',
          'Ejemplo: Animal → Perro, Gato',
        ]),
    _ModuleSpec(6, '2.6 — Polimorfismo', 45,
        intro:
            'Aprende polimorfismo para que objetos de diferentes clases respondan al mismo mensaje de manera distinta. Comprende sobrecarga y sobrescritura.',
        topics: [
          'Polimorfismo en tiempo de compilación (sobrecarga)',
          'Polimorfismo en tiempo de ejecución (sobrescritura)',
          'Uso de interfaces para polimorfismo',
          'Ejemplo: lista de Figuras que pueden calcular área',
          'Polimorfismo paramétrico (generics)',
        ]),
    _ModuleSpec(7, '2.7 — Composición vs. Herencia', 35,
        intro:
            'Comprende las diferencias clave entre composición y herencia. Aprende cuándo usar cada enfoque y el principio "preferir composición sobre herencia".',
        topics: [
          'Diferencias clave entre composición y herencia',
          'Principio: "preferir composición sobre herencia"',
          'Ejemplo: Auto tiene un Motor (composición)',
          'Ventajas y desventajas de cada enfoque',
          'Delegación vs. herencia',
        ]),
    _ModuleSpec(8, '2.8 — Principios SOLID (introducción práctica)', 50,
        intro:
            'Introduce los principios SOLID para escribir código orientado a objetos mantenible y extensible. Aprende con ejemplos prácticos.',
        topics: [
          'S: Responsabilidad Única (SRP)',
          'O: Abierto/Cerrado (OCP)',
          'L: Sustitución de Liskov (LSP)',
          'I: Segregación de Interfaces (ISP)',
          'D: Inversión de Dependencias (DIP)',
          'Ejemplos simples aplicados a clases pequeñas',
        ]),
    _ModuleSpec(9, '2.9 — UML Básico para POO', 35,
        intro:
            'Aprende a leer y crear diagramas UML básicos para representar clases y sus relaciones. Comprende asociación, agregación, composición y herencia.',
        topics: [
          'Diagramas de clases básicos',
          'Relaciones: asociación, agregación, composición',
          'Representación de herencia en UML',
          'Cómo leer y crear un UML simple',
          'Herramientas para crear diagramas UML',
        ]),
    _ModuleSpec(10, '2.10 — Excepciones y Manejo de Errores en POO', 40,
        intro:
            'Domina el manejo de errores orientado a objetos. Aprende a crear y usar excepciones personalizadas para un mejor control de errores.',
        topics: [
          'Manejo de errores orientado a objetos (try/catch/finally)',
          'Crear clases de excepciones personalizadas',
          'Ejemplo: SaldoInsuficienteException',
          'Jerarquías de excepciones',
          'Mejores prácticas en manejo de excepciones',
        ]),
    _ModuleSpec(11, '2.11 — Patrones de Diseño Iniciales', 55,
        intro:
            'Introduce patrones de diseño fundamentales para resolver problemas comunes en POO. Aprende Singleton, Factory Method, Strategy y Observer.',
        topics: [
          'Singleton (una sola instancia)',
          'Factory Method (creación de objetos)',
          'Strategy (intercambiar comportamientos)',
          'Observer (notificaciones entre objetos)',
          'Aplicaciones en proyectos pequeños',
          'Cuándo usar cada patrón',
        ]),
    _ModuleSpec(12, '2.12 — Buenas Prácticas y Clean Code en POO', 45,
        intro:
            'Aprende buenas prácticas específicas para POO. Domina conceptos de cohesión, acoplamiento y organización de código orientado a objetos.',
        topics: [
          'Cohesión alta, acoplamiento bajo',
          'Uso correcto de namespaces/paquetes',
          'Nombres semánticos en clases y métodos',
          'Organización de proyectos POO',
          'Refactoring en código orientado a objetos',
        ]),
    _ModuleSpec(13, '2.13 — Mini-Proyectos Integradores', 60,
        intro:
            'Aplica todos los conocimientos de POO en proyectos prácticos. Desarrolla sistemas completos usando herencia, polimorfismo y encapsulamiento.',
        topics: [
          'Sistema de gestión de estudiantes (Estudiante, Curso, Profesor)',
          'Simulador de figuras geométricas con polimorfismo',
          'Inventario de tienda con herencia y composición',
          'Aplicación de principios SOLID',
          'Documentación y diagramas UML',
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

  String _practiceId(int idx) => 'world2:m$idx:practice';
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
      id: 'world2:boss:guardian',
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
        title: const Text('Mundo 2 — Castillo de los Objetos'),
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
                              'Castillo de los Objetos',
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
                        'Objetivo del Mundo 2',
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
                    'Dominar los principios de la Programación Orientada a Objetos (POO), comprender cómo modelar problemas del mundo real en código y sentar las bases de la arquitectura orientada a objetos.',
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
              final isUnlocked =
                  index == 0 || _isModuleDone(_modules[index - 1].index);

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
