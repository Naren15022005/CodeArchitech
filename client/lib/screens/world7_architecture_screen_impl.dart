import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';
import 'module_detail_screen.dart';

/// World 7 — Torre del Arquitecto (clean impl)
class World7ArchitectureScreen extends StatefulWidget {
  const World7ArchitectureScreen({super.key});

  @override
  State<World7ArchitectureScreen> createState() =>
      _World7ArchitectureScreenState();
}

class _World7ArchitectureScreenState extends State<World7ArchitectureScreen> {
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
  }

  Future<void> _openModule(BuildContext context,
      {required String moduleId,
      required String title,
      required int xp,
      required String intro,
      List<String>? topics}) async {
    print('DEBUG: _openModule called with moduleId: $moduleId');
    print('DEBUG: practiceId(1) returns: ${practiceId(1)}');
    print('DEBUG: moduleId == practiceId(1): ${moduleId == practiceId(1)}');

    // Interceptar módulo 1 para mostrar estructura especial de temas
    if (moduleId == practiceId(1)) {
      print('DEBUG: Navigating to custom World 7 Module 1 screen');
      final result = await Navigator.of(context).push<bool>(MaterialPageRoute(
          builder: (_) =>
              _World7Module1Screen(moduleId: moduleId, title: title, xp: xp)));
      if (result == true && mounted) setState(() {});
      return;
    }

    print('DEBUG: Using standard module navigation');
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
    final idsPractice = practiceId(m.index);
    final idsMission = missionId(m.index);
    final donePractice = _isCompleted(idsPractice);
    final doneMission = _isCompleted(idsMission);

    final isPracticeDone = donePractice;
    final Color indexBg = isPracticeDone ? Colors.green : _bg;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
          color: isPracticeDone ? const Color(0xFF1B5E20) : _card,
          borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: () => _openModule(context,
            moduleId: idsPractice,
            title: 'M${m.index} — ${m.title}',
            xp: baseModuleXp,
            intro: m.objective,
            topics: m.topics),
        leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
                color: indexBg, borderRadius: BorderRadius.circular(8)),
            child: Center(
                child: doneMission
                    ? const Icon(Icons.check, color: Colors.white)
                    : Text('${m.index}',
                        style: const TextStyle(color: Colors.white)))),
        title: Text(m.title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(m.objective, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 6),
          Wrap(
              spacing: 6,
              children: m.topics
                  .map((t) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(t,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12))))
                  .toList())
        ]),
        trailing: _xpChip(baseModuleXp),
      ),
    );
  }

  Widget _bossCard(BuildContext context, bool enabled) => Card(
      color: _card,
      child: Padding(
          padding: const EdgeInsets.all(12),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
                    onPressed: enabled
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
                    child: Text(enabled
                        ? 'Enfrentar Jefe +${baseModuleXp * 5} XP'
                        : 'Completa todos los módulos para desbloquear el Boss')))
          ])));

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
                    ]),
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
          ],
          const SizedBox(height: 20),
          const Text('🏯 Boss Challenge',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 12),
          _bossCard(context, allDone),
        ]),
      ),
    );
  }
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

  @override
  void initState() {
    super.initState();
    print(
        'DEBUG: _World7Module1ScreenState initialized with moduleId: ${widget.moduleId}, title: ${widget.title}');
  }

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
      title: 'Programación vs Desarrollo vs Ingeniería',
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
      title: 'Stakeholders y gestión de expectativas',
      description:
          'Identifica stakeholders clave y aprende a gestionar expectativas para asegurar el éxito del proyecto.',
      content:
          'Los stakeholders incluyen usuarios, clientes, gerentes, desarrolladores y otros actores que afectan o son afectados por el proyecto.',
    ),
  ];

  Set<int> completedTopics = {};

  void _markTopicCompleted(int topicId) {
    setState(() {
      completedTopics.add(topicId);
    });
  }

  bool get _allTopicsCompleted => completedTopics.length == topics.length;

  void _openTopicDetail(_TopicSpec topic) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _card,
        title: Text(
          topic.title,
          style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                topic.description,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 16),
              Text(
                topic.content,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child:
                const Text('Cerrar', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () {
              _markTopicCompleted(topic.id);
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent,
              foregroundColor: Colors.black,
            ),
            child: const Text('Marcar como completado'),
          ),
        ],
      ),
    );
  }

  void _takeExam() {
    // Aquí se podría navegar a una pantalla de examen específica
    // Por ahora, simularemos completar el módulo
    AppState().registerAttempt(
      challenge: Challenge(
        id: widget.moduleId,
        title: widget.title,
        type: ChallengeType.mcq,
        difficulty: 1,
        baseXp: widget.xp,
        tags: ['fundamentos', 'ingenieria-software'],
        statement: 'Examen del módulo: ${widget.title}',
      ),
      correctness: 1.0,
    );
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: _card,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📚 ${widget.title}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Fundamentos de Ingeniería de Software',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.checklist, color: _accent, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        'Progreso: ${completedTopics.length}/${topics.length} temas',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: completedTopics.length / topics.length,
                          backgroundColor: Colors.white24,
                          valueColor: AlwaysStoppedAnimation<Color>(_accent),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Temas
            const Text(
              'Temas del módulo',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            ...topics.map((topic) => _buildTopicCard(topic)),

            const SizedBox(height: 24),

            // Botón de examen
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: _allTopicsCompleted
                    ? _accent.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _allTopicsCompleted ? _accent : Colors.grey,
                  width: 2,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(
                    Icons.quiz,
                    size: 32,
                    color: _allTopicsCompleted ? _accent : Colors.grey,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Examen del Módulo',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _allTopicsCompleted ? Colors.white : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _allTopicsCompleted
                        ? 'Completa el examen para obtener +${widget.xp} XP'
                        : 'Completa todos los temas para desbloquear el examen',
                    style: TextStyle(
                      fontSize: 13,
                      color: _allTopicsCompleted ? Colors.white70 : Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _allTopicsCompleted ? _takeExam : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Realizar Examen (+${widget.xp} XP)',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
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

  Widget _buildTopicCard(_TopicSpec topic) {
    final isCompleted = completedTopics.contains(topic.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFF1B5E20) : _card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted ? _accent : _accent.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _openTopicDetail(topic),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isCompleted ? _accent : _accent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(Icons.check, color: Colors.black, size: 24)
                        : Text(
                            '${topic.id}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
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
                        topic.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        topic.description,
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
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white54,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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
