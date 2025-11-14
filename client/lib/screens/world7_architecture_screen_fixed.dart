import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';
import 'module_detail_screen.dart';

class World7ArchitectureScreenFixed extends StatefulWidget {
  const World7ArchitectureScreenFixed({super.key});

  @override
  State<World7ArchitectureScreenFixed> createState() =>
      _World7ArchitectureScreenFixedState();
}

class _World7ArchitectureScreenFixedState
    extends State<World7ArchitectureScreenFixed> {
  static const int baseModuleXp = 40;
  static const _bg = Color(0xFF121212);
  static const _card = Color(0xFF1E1E1E);
  static const _accent = Color(0xFF00ff9d);

  String introId(int i) => 'world7:m${i}:intro';
  String practiceId(int i) => 'world7:m${i}:practice';
  String missionId(int i) => 'world7:m${i}:mission';
  String bossId() => 'world7:boss:integrator';

  final List<_ArchModule> modules = const [
    _ArchModule(
        index: 1,
        title: '1 — Fundamentos',
        objective: 'Fundamentos y roles',
        topics: ['fundamentos', 'requerimientos', 'stakeholders']),
    _ArchModule(
        index: 2,
        title: '2 — SDLC',
        objective: 'Modelos y procesos',
        topics: ['sdlc', 'scrum', 'kanban']),
    _ArchModule(
        index: 3,
        title: '3 — Requisitos',
        objective: 'Recolección y priorización',
        topics: ['requisitos', 'priorización', 'casos-de-uso']),
    _ArchModule(
        index: 4,
        title: '4 — Arquitectura',
        objective: 'Patrones y estilos',
        topics: ['arquitectura', 'patrones', 'design']),
    _ArchModule(
        index: 5,
        title: '5 — Modelado',
        objective: 'UML y C4',
        topics: ['modelado', 'uml', 'c4']),
    _ArchModule(
        index: 6,
        title: '6 — Calidad',
        objective: 'Testing y métricas',
        topics: ['testing', 'qa', 'metrics']),
    _ArchModule(
        index: 7,
        title: '7 — Seguridad',
        objective: 'Seguridad y confiabilidad',
        topics: ['fundamentos', 'requerimientos', 'stakeholders']),
    _ArchModule(
        index: 8,
        title: '8 — DevOps',
        objective: 'CI/CD e IaC',
        topics: ['ci', 'cd', 'devops']),
    _ArchModule(
        index: 9,
        title: '9 — Gestión',
        objective: 'Gestión de proyectos',
        topics: ['gestion', 'estimacion', 'herramientas']),
    _ArchModule(
        index: 10,
        title: '10 — Escalado',
        objective: 'Escalabilidad y migración',
        topics: ['escalabilidad', 'refactor', 'migracion']),
    _ArchModule(
        index: 11,
        title: '11 — Ética',
        objective: 'Ética profesional',
        topics: ['etica', 'privacidad', 'licencias']),
  ];

  bool _isCompleted(String id) =>
      AppState().attempts[id]?.any((a) => a.attempt.completed) ?? false;

  void _award(BuildContext context, String ch, String title, int xp,
      List<String> tags) {
    final challenge = Challenge(
        id: ch,
        title: title,
        type: ChallengeType.mcq,
        difficulty: 1,
        baseXp: xp,
        tags: tags,
        statement: title);
    AppState().registerAttempt(challenge: challenge, correctness: 1.0);
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('¡Completado $title (+$xp xp)!'),
        backgroundColor: _accent));
  }

  Future<void> _openModule(BuildContext context,
      {required String moduleId,
      required String title,
      required int xp,
      required String intro,
      List<String>? topics}) async {
    // Interceptar módulo 1 para mostrar estructura especial de temas
    if (moduleId == practiceId(1)) {
      final result = await Navigator.of(context).push<bool>(MaterialPageRoute(
          builder: (_) =>
              _World7Module1Screen(moduleId: moduleId, title: title, xp: xp)));
      if (result == true && mounted) setState(() {});
      return;
    }

    final result = await Navigator.of(context).push<bool>(MaterialPageRoute(
        builder: (_) => ModuleDetailScreen(
            moduleId: moduleId,
            title: title,
            xp: xp,
            intro: intro,
            topics: topics)));
    if (result == true && mounted) setState(() {});
  }

  Widget _xpChip(int xp) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: Colors.white12, borderRadius: BorderRadius.circular(20)),
      child: Text('+${xp} XP', style: const TextStyle(color: Colors.white70)));

  Widget _moduleCard(BuildContext context, _ArchModule m) {
    final idsIntro = introId(m.index);
    final idsPractice = practiceId(m.index);
    final idsMission = missionId(m.index);

    final doneIntro = _isCompleted(idsIntro);
    final donePractice = _isCompleted(idsPractice);
    final doneMission = _isCompleted(idsMission);

    return Card(
      color: _card,
      child: ListTile(
        onTap: () => _openModule(context,
            moduleId: idsPractice,
            title: 'M${m.index} — ${m.title}',
            xp: baseModuleXp,
            intro: m.objective,
            topics: m.topics),
        leading: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
                color: donePractice ? Colors.green : _bg,
                borderRadius: BorderRadius.circular(8)),
            child: Center(
                child: doneMission
                    ? const Icon(Icons.check, color: Colors.white)
                    : Text('${m.index}',
                        style: const TextStyle(color: Colors.white)))),
        title: Text(m.title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle:
            Text(m.objective, style: const TextStyle(color: Colors.white70)),
        trailing: _xpChip(baseModuleXp),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final completedCount =
        modules.where((m) => _isCompleted(practiceId(m.index))).length;
    final pct = modules.isEmpty ? 0.0 : completedCount / modules.length;
    final allDone = modules.every((m) => _isCompleted(missionId(m.index)));

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
          title: const Text('🗼 Mundo 7 — Torre del Arquitecto'),
          backgroundColor: _card,
          foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: _card, borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.all(20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('🗼 Torre del Arquitecto',
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 8),
                    const Text(
                        'Ingeniería de Software y Arquitectura de Sistemas',
                        style: TextStyle(fontSize: 16, color: Colors.white70)),
                    const SizedBox(height: 12),
                    Row(children: [
                      const Icon(Icons.timeline,
                          color: Colors.white70, size: 16),
                      const SizedBox(width: 8),
                      Text('Progreso: $completedCount/${modules.length}',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12)),
                      const SizedBox(width: 12),
                      Expanded(
                          child: LinearProgressIndicator(
                              value: pct,
                              backgroundColor: Colors.white24,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  Colors.white))),
                      const SizedBox(width: 8),
                      Text('${(pct * 100).toStringAsFixed(0)}%',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ])
                  ])),
          const SizedBox(height: 12),
          const Text('Módulos de aprendizaje',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 12),
          for (var m in modules) ...[
            _moduleCard(context, m),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 20),
          const Text('🏯 Boss Challenge',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 12),
          Card(
            color: _card,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('🏯 Boss — Integrador de Arquitectura',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 8),
                    const Text(
                        'Diseña la arquitectura de un sistema que resuelva un problema real y documenta tus decisiones.',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: allDone
                            ? () => _award(
                                context,
                                bossId(),
                                'Boss — Arquitecto Integrador',
                                baseModuleXp * 5,
                                ['architecture', 'boss'])
                            : null,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: _accent,
                            foregroundColor: Colors.black),
                        child: Text(allDone
                            ? 'Enfrentar Jefe +${baseModuleXp * 5} XP'
                            : 'Completa todos los módulos para desbloquear el Boss'),
                      ),
                    )
                  ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _ArchModule {
  final int index;
  final String title;
  final String objective;
  final List<String> topics;
  const _ArchModule(
      {required this.index,
      required this.title,
      required this.objective,
      required this.topics});
}

/// Pantalla especial para el Módulo 1 del Mundo 7 con temas individuales
class _World7Module1Screen extends StatefulWidget {
  final String moduleId;
  final String title;
  final int xp;

  const _World7Module1Screen({
    required this.moduleId,
    required this.title,
    required this.xp,
  });

  @override
  State<_World7Module1Screen> createState() => _World7Module1ScreenState();
}

class _World7Module1ScreenState extends State<_World7Module1Screen> {
  static const _bg = Color(0xFF121212);
  static const _card = Color(0xFF1E1E1E);
  static const _accent = Color(0xFF00ff9d);

  // Temas específicos del módulo 1
  final List<_TopicSpec> topics = const [
    _TopicSpec(
      id: 1,
      title: 'Definición, rol e importancia',
      description:
          'Comprende qué es la ingeniería de software, su rol en la industria moderna y por qué es fundamental para el desarrollo tecnológico actual.',
      content:
          'La ingeniería de software es una disciplina que aplica principios de ingeniería al desarrollo, mantenimiento y gestión de sistemas de software.',
    ),
    _TopicSpec(
      id: 2,
      title: 'Programar vs Desarrollar vs Ingeniería',
      description:
          'Distingue entre programar, desarrollar software y hacer ingeniería de software. Cada nivel tiene responsabilidades y enfoques diferentes.',
      content:
          'Programar es escribir código. Desarrollar es crear software completo. Ingeniería de software incluye procesos, metodologías y gestión del ciclo de vida completo.',
    ),
    _TopicSpec(
      id: 3,
      title: 'Paradigmas de desarrollo',
      description:
          'Explora los diferentes paradigmas: estructurado, orientado a objetos, orientado a servicios y orientado a eventos.',
      content:
          'Cada paradigma ofrece diferentes formas de organizar, estructurar y pensar sobre el código y la arquitectura de sistemas.',
    ),
    _TopicSpec(
      id: 4,
      title: 'Ingeniería de requerimientos',
      description:
          'Aprende técnicas para capturar, analizar y validar requerimientos de software de manera efectiva.',
      content:
          'Los requerimientos son la base de todo proyecto de software. Su correcta captura y análisis determina el éxito del proyecto.',
    ),
    _TopicSpec(
      id: 5,
      title: 'Gestión de Stakeholders',
      description:
          'Entiende cómo identificar, comunicarte y gestionar las expectativas de todos los interesados en el proyecto.',
      content:
          'Los stakeholders incluyen clientes, usuarios, gerentes, desarrolladores y más. Cada grupo tiene necesidades y expectativas únicas.',
    ),
  ];

  void _openTopicDetail(_TopicSpec topic) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _TopicDetailScreen(topic: topic),
    ));
  }

  void _openExam() {
    // TODO: Implementar navegación al examen del módulo
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Examen próximamente disponible')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _accent.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '+${widget.xp} XP',
              style: TextStyle(color: _accent, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Introducción del módulo
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _accent.withOpacity(0.3)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📚 Fundamentos de Ingeniería de Software',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Este módulo establece las bases de la ingeniería de software. '
                    'Cada tema te ayudará a comprender los conceptos fundamentales necesarios '
                    'para convertirte en un ingeniero de software profesional.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Lista de temas individuales
            const Text(
              'Temas del módulo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            ...topics.map((topic) => _buildTopicCard(topic)),

            const SizedBox(height: 24),

            // Botón de examen
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_accent.withOpacity(0.2), _accent.withOpacity(0.1)],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _accent),
              ),
              child: Column(
                children: [
                  Icon(Icons.quiz, color: _accent, size: 40),
                  const SizedBox(height: 12),
                  const Text(
                    'Examen del Módulo',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Completa todos los temas para desbloquear el examen',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _openExam,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Iniciar Examen',
                      style: TextStyle(fontWeight: FontWeight.bold),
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

  Widget _buildTopicCard(_TopicSpec topic) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _openTopicDetail(topic),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Número del tema
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _accent),
                ),
                child: Center(
                  child: Text(
                    '${topic.id}',
                    style: TextStyle(
                      color: _accent,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Contenido del tema
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      topic.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      topic.description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Icono de flecha
              Icon(
                Icons.arrow_forward_ios,
                color: _accent,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modelo para especificación de tema individual
class _TopicSpec {
  final int id;
  final String title;
  final String description;
  final String content;

  const _TopicSpec({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
  });
}

/// Pantalla de detalle de un tema individual
class _TopicDetailScreen extends StatelessWidget {
  final _TopicSpec topic;

  const _TopicDetailScreen({required this.topic});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF121212);
    const card = Color(0xFF1E1E1E);
    const accent = Color(0xFF00ff9d);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Tema ${topic.id}',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Número del tema destacado
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: accent, width: 2),
              ),
              child: Center(
                child: Text(
                  '${topic.id}',
                  style: const TextStyle(
                    color: accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Título del tema
            Text(
              topic.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Descripción
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                topic.description,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Contenido detallado
            const Text(
              'Contenido',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: accent.withOpacity(0.3)),
              ),
              child: Text(
                topic.content,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Botón de completar tema
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Tema marcado como completado')),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Marcar como completado',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
