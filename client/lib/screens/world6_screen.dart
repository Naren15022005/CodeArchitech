import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'module_detail_screen.dart';

class World6Screen extends StatefulWidget {
  const World6Screen({super.key});

  @override
  State<World6Screen> createState() => _World6ScreenState();
}

class _ModuleSpec6 {
  final int index;
  final String title;
  final int xp;
  final String intro;
  final List<String> topics;
  const _ModuleSpec6(this.index, this.title, this.xp,
      {required this.intro, required this.topics});
}

class _World6ScreenState extends State<World6Screen> {
  final List<_ModuleSpec6> _modules = const [
    _ModuleSpec6(1, '6.1 — Arquitectura de Frontend', 35,
        intro:
            'Patrones de arquitectura frontend: componentes, estado local/centralizado, comunicación y organización de proyectos.',
        topics: [
          'Single Page Apps vs Multi Page',
          'Componentes y composición',
          'Patrones de estado (local, global, server-state)',
        ]),
    _ModuleSpec6(2, '6.2 — Componentes Avanzados', 30,
        intro:
            'Reutilización, composición, ciclo de vida y patrones avanzados para componentes en frameworks modernos.',
        topics: [
          'Reutilización y composición de componentes',
          'Ciclo de vida de componentes (React, Vue, Angular)',
          'Props avanzadas y tipado (TypeScript)',
        ]),
    _ModuleSpec6(3, '6.3 — Manejo de Estado Avanzado', 35,
        intro:
            'Estado local vs global, librerías de estado, persistencia y optimización para aplicaciones frontend modernas.',
        topics: [
          'Estado local vs global',
          'Librerías: Redux, Zustand, MobX, Pinia, NgRx',
          'Persistencia de estado',
          'Normalización de datos en estado',
          'Optimización de renders',
        ]),
    _ModuleSpec6(4, '6.4 — Estilización Avanzada', 40,
        intro:
            'CSS-in-JS, Tailwind avanzado, diseño responsivo, animaciones y optimización de estilos para aplicaciones modernas.',
        topics: [
          'CSS-in-JS (styled-components, Emotion)',
          'Tailwind avanzado — theming y plugins',
          'Diseño responsivo avanzado (clamp, minmax, Grid)',
          'Animaciones avanzadas (Framer Motion, GSAP)',
          'Accesibilidad y contraste',
          'Optimización de renders y estilos',
        ]),
    _ModuleSpec6(5, '6.5 — Conectividad y Fetch Avanzado', 40,
        intro:
            'Fetch y Axios avanzado, GraphQL en frontend, WebSockets, SSE, manejo de errores y caching en cliente.',
        topics: [
          'Fetch API y Axios avanzado',
          'GraphQL en frontend (Apollo Client, Relay)',
          'WebSockets',
          'Server-Sent Events (SSE)',
          'Manejo de errores y reintentos',
          'Client-side data caching (React Query, SWR)',
        ]),
    _ModuleSpec6(6, '6.6 — State Management y Data Fetching', 35,
        intro:
            'Patrones para gestionar el estado en apps frontend y sincronización con APIs y caches.',
        topics: [
          'State local vs global',
          'ORM-clients / react-query / SWR',
          'Optimización: code-splitting, lazy loading, CWV y caching',
        ]),
    _ModuleSpec6(7, '6.7 — Performance en Frontend', 40,
        intro:
            'Testing en frontend: unit, integración, E2E, mocks y accesibilidad.',
        topics: [
          'Unit testing de componentes (Jest, Vitest, Mocha)',
          'Testing de integración (React Testing Library, Cypress)',
          'Mock de APIs y datos en pruebas',
          'Pruebas de accesibilidad y UI visual',
        ]),
    _ModuleSpec6(8, '6.8 — UX/UI Profesional', 30,
        intro:
            'Principios de diseño, microinteracciones, accesibilidad y pruebas de usabilidad para interfaces profesionales.',
        topics: [
          'Principios de diseño de interfaces',
          'Microinteracciones y feedback al usuario',
          'Diseño inclusivo y accesible',
          'Diseño móvil-first vs desktop-first',
          'Usabilidad y pruebas con usuarios',
        ]),
    _ModuleSpec6(9, '6.9 — Seguridad en Frontend', 25,
        intro:
            'Validación de inputs, protección contra XSS/CSRF, HTTPS, cookies seguras y gestión de tokens en clientes.',
        topics: [
          'Validación de inputs en cliente',
          'Protección contra XSS y CSRF',
          'HTTPS y seguridad de cookies',
          'Gestión segura de tokens (JWT en cliente)',
        ]),
    _ModuleSpec6(10, '6.10 — Integraciones y Ecosistema', 30,
        intro:
            'Librerías UI, i18n, PWAs, Service Workers y conexión a APIs externas (pagos, mapas).',
        topics: [
          'Librerías UI (Material UI, Ant Design, Chakra)',
          'Internacionalización (i18n)',
          'PWA (Progressive Web Apps)',
          'Offline-first y Service Workers',
          'Integración con APIs externas (mapas, pagos, redes sociales)',
        ]),
    _ModuleSpec6(11, '6.11 — DevOps para Frontend', 30,
        intro:
            'Entornos, deploys (Vercel/Netlify/Firebase/AWS), CI/CD y monitoreo de errores en cliente.',
        topics: [
          'Entornos (dev, staging, prod)',
          'Deploy en Vercel, Netlify, Firebase Hosting, AWS Amplify',
          'CI/CD para frontend',
          'Monitoreo de errores en cliente (Sentry, LogRocket)',
        ]),
  ];

  String _practiceId(int idx) => 'world6:m$idx:practice';

  bool _isDone(int idx) {
    final id = _practiceId(idx);
    return AppState().attempts[id]?.any((a) => a.attempt.completed) ?? false;
  }

  int get _completedCount => _modules.where((m) => _isDone(m.index)).length;

  double get _pct => _modules.isEmpty ? 0 : _completedCount / _modules.length;

  Future<void> _openModule(_ModuleSpec6 m) async {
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

  Widget _buildModuleCard(_ModuleSpec6 m) {
    final isDone = _isDone(m.index);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFF2E7D32) : const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? const Color(0xFF43A047)
              : const Color(0xFF43A047).withOpacity(0.3),
          width: 2,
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
                        ? const Color(0xFF43A047)
                        : const Color(0xFF43A047).withOpacity(0.2),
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
                              color: Color(0xFF43A047),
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
                    color: const Color(0xFF43A047).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '+${m.xp} XP',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF43A047),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),
      appBar: AppBar(
        title: const Text('Mundo 6 — Frontend Avanzado'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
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
                    '🎨 Frontend Avanzado',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Interfaces modernas, rendimiento y buenas prácticas.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.desktop_windows,
                          color: Colors.white70, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        'Progreso: $_completedCount/${_modules.length}',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 12),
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
                      Text('${(_pct * 100).toStringAsFixed(0)}%',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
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

            // Module list (styled like World 4)
            for (final m in _modules) _buildModuleCard(m),
          ],
        ),
      ),
    );
  }
}
