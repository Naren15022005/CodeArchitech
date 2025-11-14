import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'module_detail_screen.dart';

class World5Screen extends StatefulWidget {
  const World5Screen({super.key});

  @override
  State<World5Screen> createState() => _World5ScreenState();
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

class _World5ScreenState extends State<World5Screen> {
  final List<_ModuleSpec> _modules = const [
    _ModuleSpec(1, '5.1 — Fundamentos del Backend', 40,
        intro:
            'Fundamentos: HTTP, APIs, sesiones, REST vs GraphQL, WebSockets y arquitectura. ',
        topics: [
          'Qué es el Backend',
          'Frontend vs Backend',
          'Cliente, servidor y APIs',
          'Request/Response y ciclo de vida',
          'HTTP/HTTPS y métodos',
          'Estado y sesiones (cookies vs JWT)',
          'REST vs SOAP',
          'Introducción a GraphQL',
          'WebSockets (tiempo real)',
          'Arquitectura: Monolito vs Microservicios',
          'MVC y Clean Architecture',
          'Capas: Controladores/Servicios/Repositorios',
        ]),
    _ModuleSpec(2, '5.2 — Lenguajes y Frameworks Backend', 35,
        intro:
            'Lenguajes populares, frameworks clave y buenas prácticas: modularidad, middlewares y manejo de errores.',
        topics: [
          'Lenguajes populares (Node.js, Python, PHP, Java, C#)',
          'Frameworks y librerías clave',
          'Buenas prácticas: modularidad y middleware',
          'Manejo de errores y logging',
        ]),
    _ModuleSpec(3, '5.3 — Persistencia y Bases de Datos', 45,
        intro:
            'Fundamentos de persistencia: SQL vs NoSQL, transacciones, índices, diseño y buenas prácticas para almacenar datos.',
        topics: [
          'Fundamentos de Persistencia',
          '¿Qué es persistencia? Archivos vs BDs.',
          'Tipos de almacenamiento: plano, relacional, NoSQL.',
          'Conexión entre backend y BD (drivers, ORMs).',
          'Bases de Datos Relacionales (SQL)',
          'Conceptos: tablas, filas, columnas, claves primarias y foráneas.',
          'Normalización (formas normales).',
          'Restricciones e integridad referencial.',
          'Consultas SQL (SELECT, INSERT, UPDATE, DELETE).',
          'Joins (INNER, LEFT, RIGHT, FULL).',
          'Subconsultas.',
          'Vistas, índices, triggers, procedimientos almacenados.',
          'Transacciones (ACID).',
          'Bases de Datos No Relacionales (NoSQL)',
          'Diferencias vs SQL.',
          'Documentos (MongoDB).',
          'Clave-valor (Redis).',
          'Columnar (Cassandra).',
          'Grafos (Neo4j).',
          'Cuándo usar SQL vs NoSQL.',
          'Buenas prácticas en desarrollo backend (modularidad, middlewares, manejo de errores).',
        ]),
    _ModuleSpec(4, '5.4 — ORM & Herramientas de Conexión', 30,
        intro:
            'ORMs, drivers y herramientas para conectar tu backend con bases de datos; migraciones y prácticas de seeds.',
        topics: [
          'Qué es un ORM (Object Relational Mapping).',
          'Ejemplos: Prisma, Sequelize, TypeORM, Hibernate, Entity Framework.',
          'Migraciones y seeds.',
          'Ventajas y desventajas frente a SQL crudo.',
        ]),
    _ModuleSpec(5, '5.5 — Seguridad y Autenticación', 40,
        intro:
            'Autenticación, autorización, gestión de sesiones, tokens y prácticas de seguridad para proteger aplicaciones y bases de datos.',
        topics: [
          'Autenticación vs Autorización.',
          'Sesiones y Cookies.',
          'Tokens (JWT).',
          'OAuth2 y OpenID Connect.',
          'Seguridad en bases de datos (roles, permisos).',
          'Inyección SQL y cómo prevenirla.',
          'Cifrado de contraseñas (bcrypt, Argon2).',
        ]),
    _ModuleSpec(6, '5.6 — APIs y Servicios', 40,
        intro:
            'Diseño de APIs RESTful, versionado, documentación y patrones de microservicios; mensajería y colas para comunicación entre servicios.',
        topics: [
          'Diseño de APIs RESTful.',
          'Versionamiento de APIs.',
          'Documentación con Swagger / OpenAPI.',
          'Buenas prácticas de endpoints.',
          'Introducción a GraphQL APIs.',
          'Microservicios y comunicación entre servicios (RabbitMQ, Kafka).',
        ]),
    _ModuleSpec(7, '5.7 — Optimización y Escalabilidad', 40,
        intro:
            'Técnicas para optimizar rendimiento: consultas SQL, índices, caching, sharding, replicación, escalabilidad y balanceo de carga.',
        topics: [
          'Optimización de consultas SQL.',
          'Índices y caching.',
          'Sharding y replicación.',
          'Escalabilidad horizontal vs vertical.',
          'Balanceadores de carga.',
        ]),
    _ModuleSpec(8, '5.8 — Testing en Backend', 30,
        intro:
            'Prácticas de testing para backend: unit tests, integración con API y BD, mocking y pruebas de rendimiento y estrés.',
        topics: [
          'Unit testing para lógica backend.',
          'Testing de integraciones (API + BD).',
          'Mocking de bases de datos.',
          'Pruebas de rendimiento y estrés.',
        ]),
    _ModuleSpec(9, '5.9 — DevOps y Backend', 30,
        intro:
            'Variables de entorno, entornos (dev/staging/prod), contenedores básicos (Docker), CI/CD y monitoreo/logging para backend.',
        topics: [
          'Variables de entorno.',
          'Configuración de entornos (dev, staging, prod).',
          'Contenedores (Docker, básico).',
          'Integración continua y despliegue continuo (CI/CD).',
          'Monitoreo y logging en backend.',
        ])
  ];

  String _practiceId(int idx) => 'world5:m$idx:practice';

  bool _isDone(int idx) {
    final id = _practiceId(idx);
    return AppState().attempts[id]?.any((a) => a.attempt.completed) ?? false;
  }

  int get _completedCount => _modules.where((m) => _isDone(m.index)).length;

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

  Widget _buildModuleCard(_ModuleSpec m) {
    final isDone = _isDone(m.index);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFF4A148C) : const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDone
              ? const Color(0xFF8E24AA)
              : const Color(0xFF8E24AA).withOpacity(0.3),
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
                  colors: [Color(0xFF3949ab), Color(0xFF5c6bc0)],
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
            const SizedBox(height: 18),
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
