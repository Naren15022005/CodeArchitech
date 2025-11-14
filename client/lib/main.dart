import 'package:flutter/material.dart';
import 'screens/world_list_screen.dart';
import 'screens/world0_intro_screen_new.dart';
import 'screens/world4_frontend_screen.dart';
import 'screens/world3_numeric_screen.dart';
import 'screens/world1_fundamentals_screen.dart';
import 'screens/world2_oop_screen.dart';
import 'screens/world5_screen.dart';
import 'screens/world6_screen.dart';
// temporarily use fixed variant while cleaning the original
import 'screens/world7_architecture_screen_fixed.dart';
// import 'package:flutter/services.dart'; // Unused
import 'services/persistence.dart';
import 'state/app_state.dart';
import 'dart:async';
import 'models/challenge.dart';
import 'models/user.dart';
import 'services/content_loader.dart';
import 'dart:ui'; // still used for blurred nav bar

void main() {
  runApp(const LearningGameApp());
}

class LearningGameApp extends StatefulWidget {
  const LearningGameApp({super.key});

  @override
  State<LearningGameApp> createState() => _LearningGameAppState();
}

class _LearningGameAppState extends State<LearningGameApp> {
  late final PersistenceService _persistence;
  bool _loaded = false; // raw data loaded (persistence)
  bool _ready = false; // splash finished
  Timer? _autoSaveTimer;

  @override
  void initState() {
    super.initState();
    _persistence = PersistenceService('.persist');
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await _persistence.load(AppState());
    if (mounted) setState(() => _loaded = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (mounted) setState(() => _ready = true);
    _autoSaveTimer = Timer.periodic(const Duration(seconds: 20), (_) async {
      await _persistence.save(AppState());
    });
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loader = ContentLoader();
    return MaterialApp(
      title: 'Code Architech',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: (!_loaded || !_ready)
          ? SplashScreen(loaded: _loaded)
          : HomeHubScreen(loader: loader),
    );
  }
}

class SplashScreen extends StatefulWidget {
  final bool loaded;
  const SplashScreen({super.key, required this.loaded});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Opacity(
              opacity: _opacity.value,
              child: Transform.scale(
                scale: _scale.value.clamp(0.0, 1.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(36),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [
                          theme.colorScheme.primary.withOpacity(.85),
                          theme.colorScheme.primaryContainer,
                        ]),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.primary.withOpacity(.3),
                            blurRadius: 24,
                            spreadRadius: 4,
                          )
                        ],
                      ),
                      child: Icon(
                        Icons.auto_awesome,
                        size: 72,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Code Architech',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Aprende. Juega. Domina.',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: 220,
                      child: LinearProgressIndicator(
                        value: widget.loaded ? null : null,
                        minHeight: 6,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.loaded
                          ? 'Preparando mundos...'
                          : 'Cargando progreso...',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class HomeHubScreen extends StatefulWidget {
  final ContentLoader loader;
  const HomeHubScreen({super.key, required this.loader});

  @override
  State<HomeHubScreen> createState() => _HomeHubScreenState();
}

class _HomeHubScreenState extends State<HomeHubScreen> {
  int _navIndex = 0;
  late Future<List<LoadedWorldRef>> _worldsFuture;
  late Future<List<Challenge>> _challengesFuture;
  final ScrollController _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _worldsFuture = widget.loader.loadWorlds();
    _challengesFuture = widget.loader.loadAllChallenges();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = AppState().user;
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _navIndex == 0
              ? _buildHome(theme, user)
              : _navIndex == 1
                  ? _ProgressScreen(loader: widget.loader)
                  : _navIndex == 2
                      ? const _PlaceholderSection(
                          title: 'Misiones (próximamente)')
                      : _navIndex == 3
                          ? const _PlaceholderSection(title: 'Tienda (WIP)')
                          : _SettingsScreen(
                              onStateChanged: () => setState(() {})),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(theme),
    );
  }

  Widget _buildHome(ThemeData theme, UserProfile user) {
    return FutureBuilder<List<LoadedWorldRef>>(
      future: _worldsFuture,
      builder: (context, wSnap) {
        return FutureBuilder<List<Challenge>>(
          future: _challengesFuture,
          builder: (context, cSnap) {
            final worlds = wSnap.data ?? [];
            final challenges = cSnap.data ?? [];
            return LayoutBuilder(builder: (context, box) {
              final isWide = box.maxWidth > 900;
              final isTablet = box.maxWidth > 600 && box.maxWidth <= 900;
              final horizontalPad = isWide ? 80.0 : (isTablet ? 48.0 : 20.0);
              final columnSpacing = isWide ? 50.0 : 30.0;
              final header = _buildHeader(user, theme, worlds, challenges);
              final worldsMap = _sectionCard(
                title: 'Ruta de Mundos (preview)',
                child: _buildWorldsRoadmap(worlds, challenges, preview: true),
              );
              final inventory = _sectionCard(
                title: 'Logros y Recompensas',
                child: _buildAchievementsSection(theme, worlds, challenges),
              );
              final bosses = _sectionCard(
                title: 'Bosses Temáticos',
                child: _buildBossesSection(theme),
              );

              if (isWide) {
                // Two-column responsive layout
                return Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: horizontalPad, vertical: 24),
                  child: CustomScrollView(
                    controller: _scroll,
                    slivers: [
                      SliverToBoxAdapter(child: header),
                      SliverToBoxAdapter(
                          child: SizedBox(height: columnSpacing)),
                      SliverToBoxAdapter(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  worldsMap,
                                  SizedBox(height: columnSpacing),
                                  bosses,
                                ],
                              ),
                            ),
                            const SizedBox(width: 40),
                            Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  inventory,
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SliverToBoxAdapter(child: SizedBox(height: 120)),
                    ],
                  ),
                );
              }

              // Single column (mobile / tablet stacked)
              return SingleChildScrollView(
                controller: _scroll,
                padding: EdgeInsets.symmetric(
                    horizontal: horizontalPad, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    header,
                    SizedBox(height: columnSpacing),
                    worldsMap,
                    SizedBox(height: columnSpacing),
                    inventory,
                    SizedBox(height: columnSpacing),
                    bosses,
                    const SizedBox(height: 120),
                  ],
                ),
              );
            });
          },
        );
      },
    );
  }

  Widget _buildHeader(UserProfile user, ThemeData theme,
      List<LoadedWorldRef> worlds, List<Challenge> challenges) {
    final xpPct = user.xpToNext == 0 ? 0.0 : user.xp / user.xpToNext;
    final totalChallenges = challenges.length;
    int solved = 0;
    for (final list in AppState().attempts.values) {
      if (list.any((a) => a.attempt.completed)) solved++;
    }
    final solvedPct = totalChallenges == 0 ? 0.0 : solved / totalChallenges;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  children: [
                    Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        border: Border.all(color: Colors.white24),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      height: 20,
                      width: MediaQuery.of(context).size.width *
                          xpPct.clamp(0.0, 1.0),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF3498db), Color(0xFF2ecc71)],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('XP ${user.xp}/${user.xpToNext}',
                                style: const TextStyle(fontSize: 11)),
                            Text('${(xpPct * 100).toStringAsFixed(0)}%',
                                style: const TextStyle(fontSize: 11)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
            'Global: $solved/$totalChallenges (${(solvedPct * 100).toStringAsFixed(0)}%)',
            style: const TextStyle(fontSize: 11, color: Colors.white70)),
      ],
    );
  }

  Widget _buildWorldsRoadmap(List<LoadedWorldRef> worlds, List<Challenge> all,
      {bool preview = false}) {
    // Map quick access for existing worlds
    final map = {for (final w in worlds) w.id: w};
    // Roadmap definition (emoji + display + internal IDs)
    final roadmap = <_RoadmapWorldEntry>[
      const _RoadmapWorldEntry(
          order: 0,
          label: '🏞️ Caverna del Saber',
          subtitle: 'Origen del Código',
          ids: ['world0'],
          tier: _Tier.base),
      const _RoadmapWorldEntry(
          order: 1,
          label: '�🌲 Bosque Lógico',
          subtitle: 'Fundamentos',
          ids: ['world1_js', 'world1_php'],
          tier: _Tier.base),
      const _RoadmapWorldEntry(
          order: 3,
          label: '🏰 Castillo de los Objetos',
          subtitle: 'POO & Abstracción',
          ids: ['world2'],
          tier: _Tier.base),
      const _RoadmapWorldEntry(
          order: 2,
          label: '🌀 Laberinto Numérico',
          subtitle: 'Matemáticas & Estructuras',
          ids: ['world3'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 4,
          label: '🏕️ Valle del Frontend',
          subtitle: 'Web Básico',
          ids: ['world4'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 5,
          label: '⛏️ Minas de la Persistencia',
          subtitle: 'Backend & BDs',
          ids: ['world5'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 6,
          label: '🏙️ Ciudad de Componentes',
          subtitle: 'Frontend Avanzado',
          ids: ['world6'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 7,
          label: '🗼 Torre del Arquitecto',
          subtitle: 'Ingeniería Software',
          ids: ['world7'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 8,
          label: '🔥 Muro de Fuego',
          subtitle: 'Seguridad',
          ids: ['world8'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 9,
          label: '☁️ Reino de las Nubes',
          subtitle: 'DevOps & Cloud',
          ids: ['world9'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 10,
          label: '⚡ Laboratorio Prohibido',
          subtitle: 'IA / ML',
          ids: ['world10'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 11,
          label: '👑 Trono Gran Arquitecto',
          subtitle: 'Meta Final',
          ids: ['final'],
          tier: _Tier.finalTier),
    ];

    final visible = preview ? roadmap.take(6).toList() : roadmap;
    return LayoutBuilder(builder: (context, constraints) {
      int columns = 3;
      if (!preview) {
        if (constraints.maxWidth < 560) {
          columns = 1;
        } else if (constraints.maxWidth < 820)
          columns = 2;
        else if (constraints.maxWidth > 1200) columns = 4;
      }
      final gap = preview ? 10.0 : 18.0;
      final itemWidth = (constraints.maxWidth - (columns - 1) * gap) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final entry in visible)
            SizedBox(
              width: itemWidth,
              child: _buildRoadmapCard(entry, map, all, compact: preview),
            ),
          if (preview && roadmap.length > visible.length)
            SizedBox(
              width: itemWidth,
              child: GestureDetector(
                onTap: () => setState(() => _navIndex = 1),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: const Color(0xFF1E1E1E),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Center(
                    child: Text('Ver más...',
                        style: TextStyle(fontSize: 12, color: Colors.white70)),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildRoadmapCard(_RoadmapWorldEntry entry,
      Map<String, LoadedWorldRef> existing, List<Challenge> all,
      {bool compact = false}) {
    // Determine progress: average across ids present, with Mundo 0/1 using module practices
    double progress = 0;
    int counted = 0;
    if (entry.order == 0) {
      const int modules = 11;
      int completed = 0;
      for (int i = 1; i <= modules; i++) {
        final pid = 'world0:m$i:practice';
        if (AppState().attempts[pid]?.any((a) => a.attempt.completed) == true) {
          completed++;
        }
      }
      progress = modules == 0 ? 0 : (completed / modules);
    } else if (entry.order == 1) {
      // Mundo 1: compute from 5 structured modules
      const int modules = 5;
      int completed = 0;
      for (int i = 1; i <= modules; i++) {
        final pid = 'world1:m$i:practice';
        if (AppState().attempts[pid]?.any((a) => a.attempt.completed) == true) {
          completed++;
        }
      }
      progress = modules == 0 ? 0 : (completed / modules);
    } else if (entry.order == 2) {
      // Mundo 1 (alternate) compute from 5 structured modules (legacy)
      const int modules = 5;
      int completed = 0;
      for (int i = 1; i <= modules; i++) {
        final pid = 'world1:m$i:practice';
        if (AppState().attempts[pid]?.any((a) => a.attempt.completed) == true) {
          completed++;
        }
      }
      progress = modules == 0 ? 0 : (completed / modules);
    } else if (entry.order == 3) {
      // Mundo 2: compute from 10 modules
      const int modules = 10;
      int completed = 0;
      for (int i = 1; i <= modules; i++) {
        final pid = 'world2:m$i:practice';
        if (AppState().attempts[pid]?.any((a) => a.attempt.completed) == true) {
          completed++;
        }
      }
      progress = modules == 0 ? 0 : (completed / modules);
    } else {
      for (final id in entry.ids) {
        final ref = existing[id];
        if (ref != null) {
          final total = ref.challengeIds.length;
          if (total > 0) {
            final solved = ref.challengeIds.where((cid) {
              final atts = AppState().attempts[cid];
              return atts != null && atts.any((a) => a.attempt.completed);
            }).length;
            progress += solved / total;
            counted++;
          }
        }
      }
      if (counted > 0) progress /= counted;
    }

    // Temporal: desbloquear todos los mundos mientras llenamos datos
    final tierColor = switch (entry.tier) {
      _Tier.base => const Color(0xFF2ecc71),
      _Tier.intermedio => const Color(0xFF3498db),
      _Tier.avanzado => const Color(0xFFe67e22),
      _Tier.finalTier => const Color(0xFFf39c12),
    };
    return GestureDetector(
      onTap: () {
        if (entry.order == 0) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World0IntroScreen()),
          );
        } else if (entry.order == 1) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World1FundamentalsScreen()),
          );
        } else if (entry.order == 4) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World4FrontendScreen()),
          );
        } else if (entry.order == 5) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World5Screen()),
          );
        } else if (entry.order == 3) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World2OOPScreen()),
          );
        } else {
          // Ir a Progreso y abrir la lista filtrada del mundo
          final targetId = entry.ids.isNotEmpty ? entry.ids.first : null;
          if (targetId != null) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => WorldListScreen(
                  loader: ContentLoader(),
                  filterWorldId: targetId,
                ),
              ),
            );
          } else {
            setState(() => _navIndex = 1);
          }
        }
      },
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: 1,
        child: Container(
          padding: EdgeInsets.all(compact ? 10 : 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: tierColor.withOpacity(.6), width: 1.2),
            color: const Color(0xFF1E1E1E),
            boxShadow: [
              BoxShadow(
                color: tierColor.withOpacity(.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(entry.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: compact ? 12 : 14,
                      fontWeight: FontWeight.w600)),
              if (!compact) ...[
                const SizedBox(height: 4),
                Text(entry.subtitle,
                    style: const TextStyle(fontSize: 11, color: Colors.white70),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 10),
              ] else ...[
                const SizedBox(height: 6),
              ],
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  minHeight: compact ? 6 : 8,
                  value: counted == 0 ? 0 : progress.clamp(0.0, 1.0),
                  backgroundColor: Colors.white12,
                  valueColor: AlwaysStoppedAnimation(tierColor),
                ),
              ),
              SizedBox(height: compact ? 4 : 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (!compact)
                    const Text('Progreso',
                        style: TextStyle(fontSize: 10, color: Colors.white60)),
                  Text('${(progress * 100).toStringAsFixed(0)}%',
                      style: TextStyle(
                          fontSize: compact ? 10 : 11,
                          color: tierColor,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Card(
      elevation: 1,
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF00ff9d))),
            const SizedBox(height: 14),
            LayoutBuilder(builder: (context, constraints) {
              // Keep inner content from becoming too narrow or too wide
              final maxInner = constraints.maxWidth;
              return ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: maxInner,
                  maxWidth: maxInner,
                ),
                child: child,
              );
            }),
          ],
        ),
      ),
    );
  }

  // Removed old world circle grid (replaced by roadmap cards)

  Widget _buildAchievementsSection(
      ThemeData theme, List<LoadedWorldRef> worlds, List<Challenge> all) {
    final app = AppState();
    final attempts = app.attempts;
    final solvedIds = attempts.entries
        .where((e) => e.value.any((a) => a.attempt.completed))
        .map((e) => e.key)
        .toSet();
    final solvedCount = solvedIds.length;
    final streak = app.user.streak;
    final masteryVals = app.user.skillMastery.values.toList();
    final avgMastery = masteryVals.isEmpty
        ? 0
        : (masteryVals.reduce((a, b) => a + b) / masteryVals.length).round();
    // Distinct worlds touched
    int worldsTouched = 0;
    for (final w in worlds) {
      if (w.challengeIds.any((id) => solvedIds.contains(id))) worldsTouched++;
    }

    // Helper to calc ratio
    int clamp(int v, int max) => v > max ? max : v;

    final achievements = <_AchDef>[
      _AchDef(
        id: 'first_solve',
        title: 'Primer Paso',
        desc: 'Completa tu primer reto',
        icon: Icons.directions_walk,
        color: const Color(0xFF2ecc71),
        current: clamp(solvedCount, 1),
        target: 1,
      ),
      _AchDef(
        id: 'solve_5',
        title: 'Aprendiz Constante',
        desc: 'Resuelve 5 retos',
        icon: Icons.task_alt,
        color: const Color(0xFF3498db),
        current: clamp(solvedCount, 5),
        target: 5,
      ),
      _AchDef(
        id: 'solve_10',
        title: 'Cazador de Retos',
        desc: 'Resuelve 10 retos',
        icon: Icons.bolt,
        color: const Color(0xFFe67e22),
        current: clamp(solvedCount, 10),
        target: 10,
      ),
      _AchDef(
        id: 'mastery_60',
        title: 'Maestro Temprano',
        desc: 'Promedio de mastery 60%',
        icon: Icons.auto_awesome,
        color: const Color(0xFF9b59b6),
        current: clamp(avgMastery, 60),
        target: 60,
      ),
      _AchDef(
        id: 'streak_3',
        title: 'Racha Encendida',
        desc: 'Mantén streak de 3',
        icon: Icons.local_fire_department,
        color: Colors.orangeAccent,
        current: clamp(streak, 3),
        target: 3,
      ),
      _AchDef(
        id: 'worlds_3',
        title: 'Explorador',
        desc: 'Reta en 3 mundos',
        icon: Icons.public,
        color: const Color(0xFF16a085),
        current: clamp(worldsTouched, 3),
        target: 3,
      ),
    ];

    final unlocked = achievements.where((a) => a.unlocked).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(builder: (context, constraints) {
          const gap = 14.0;
          final itemWidth = (constraints.maxWidth - gap) / 2; // 2 columnas
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final a in achievements)
                SizedBox(width: itemWidth, child: _achievementCard(a)),
            ],
          );
        }),
        const SizedBox(height: 22),
        if (unlocked.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Recompensas obtenidas:',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  for (final a in unlocked)
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: a.color.withOpacity(.12),
                        border: Border.all(color: a.color.withOpacity(.6)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(a.icon, color: a.color, size: 24),
                          const SizedBox(height: 4),
                          Text(a.title,
                              textAlign: TextAlign.center,
                              style:
                                  const TextStyle(fontSize: 10, height: 1.1)),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          )
        else
          const Text('Aún sin recompensas. ¡Empieza a completar retos!',
              style: TextStyle(fontSize: 11, color: Colors.white70)),
      ],
    );
  }

  Widget _buildBossesSection(ThemeData theme) {
    final app = AppState();
    final solvedIds = app.attempts.entries
        .where((e) => e.value.any((a) => a.attempt.completed))
        .map((e) => e.key)
        .toSet();
    // Define bosses with unlock criteria
    final defs = <_BossDef>[
      _BossDef(
        id: 'syntax_error',
        name: 'Error de Sintaxis',
        icon: Icons.error_outline,
        color: const Color(0xFFe74c3c),
        requirementLabel: 'Completa 3 retos',
        current: solvedIds.length.clamp(0, 3),
        target: 3,
      ),
      _BossDef(
        id: 'complexity_dragon',
        name: 'Dragón de la Complejidad',
        icon: Icons.whatshot,
        color: Colors.orangeAccent,
        requirementLabel: '10 retos resueltos',
        current: solvedIds.length.clamp(0, 10),
        target: 10,
      ),
      _BossDef(
        id: 'structures_lord',
        name: 'Señor de las Estructuras',
        icon: Icons.account_tree,
        color: const Color(0xFF3498db),
        requirementLabel: 'Mastery promedio 50%',
        current: _avgMasteryPercent(app).clamp(0, 50),
        target: 50,
      ),
      _BossDef(
        id: 'browser_bug',
        name: 'Bug del Navegador',
        icon: Icons.bug_report,
        color: const Color(0xFF9b59b6),
        requirementLabel: '15 retos + streak 3',
        current: _compositeProgress(solvedIds.length, app.user.streak),
        target: 2, // composite scale (1 = retos, 2 = retos+streak)
      ),
    ];

    return LayoutBuilder(builder: (context, constraints) {
      const gap = 14.0;
      // Force 2 columns
      final itemWidth = (constraints.maxWidth - gap) / 2;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final d in defs) SizedBox(width: itemWidth, child: _bossCard(d)),
        ],
      );
    });
  }

  Widget _buildBottomNav(ThemeData theme) {
    final labels = ['Inicio', 'Progreso', 'Misiones', 'Tienda', 'Ajustes'];
    final icons = [
      Icons.home,
      Icons.show_chart,
      Icons.flag,
      Icons.store,
      Icons.settings
    ];
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: const BoxDecoration(
            color: Color(0xE61A1A1A),
            border: Border(top: BorderSide(color: Colors.white24, width: 1)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (int i = 0; i < labels.length; i++)
                _NavItem(
                  label: labels[i],
                  icon: icons[i],
                  active: _navIndex == i,
                  onTap: () => setState(() => _navIndex = i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  const _NavItem(
      {required this.label,
      required this.icon,
      required this.active,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFF00ff9d) : Colors.white;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 11, color: color)),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderSection extends StatelessWidget {
  final String title;
  const _PlaceholderSection({required this.title});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(title,
          style: const TextStyle(color: Colors.white70, fontSize: 18)),
    );
  }
}

class _AchDef {
  final String id;
  final String title;
  final String desc;
  final IconData icon;
  final Color color;
  final int current;
  final int target;
  const _AchDef({
    required this.id,
    required this.title,
    required this.desc,
    required this.icon,
    required this.color,
    required this.current,
    required this.target,
  });
  bool get unlocked => current >= target;
  double get ratio => target == 0 ? 0 : (current / target).clamp(0, 1);
}

Widget _achievementCard(_AchDef a) {
  final locked = !a.unlocked;
  final baseColor = a.color;
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: baseColor.withOpacity(.6), width: 1.1),
      color: baseColor.withOpacity(.08),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(a.icon, size: 26, color: locked ? Colors.white38 : baseColor),
            const SizedBox(width: 6),
            Expanded(
              child: Text(a.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: locked ? Colors.white70 : Colors.white)),
            )
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: a.ratio,
          minHeight: 6,
          backgroundColor: Colors.white12,
          valueColor: AlwaysStoppedAnimation(baseColor),
        ),
        const SizedBox(height: 4),
        Text(
          locked ? '${a.current}/${a.target}' : 'Completado',
          style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: locked ? Colors.white70 : baseColor),
        ),
      ],
    ),
  );
}

// (Removed old _BossItem class; replaced by _BossDef and _bossCard system)

class _BossDef {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final String requirementLabel;
  final int current;
  final int target; // simple linear or composite scale
  const _BossDef({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.requirementLabel,
    required this.current,
    required this.target,
  });
  bool get unlocked => current >= target;
  double get pct => target == 0 ? 0 : (current / target).clamp(0, 1);
}

int _avgMasteryPercent(AppState app) {
  final vals = app.user.skillMastery.values.toList();
  if (vals.isEmpty) return 0;
  return (vals.reduce((a, b) => a + b) / vals.length).round();
}

int _compositeProgress(int solved, int streak) {
  // scale: need 15 solved (gives 1) and streak >=3 (gives +1)
  int score = 0;
  if (solved >= 15) score += 1;
  if (solved >= 15 && streak >= 3) score += 1;
  return score.clamp(0, 2);
}

Widget _bossCard(_BossDef d) {
  final locked = !d.unlocked;
  return Container(
    // width comes from parent SizedBox
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: const Color(0xFF1E1E1E),
      border: Border.all(
        color: locked ? d.color.withOpacity(.4) : d.color.withOpacity(.8),
        width: 1.3,
      ),
      boxShadow: [
        BoxShadow(
          color: d.color.withOpacity(.15),
          blurRadius: 10,
          offset: const Offset(0, 4),
        )
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(d.icon,
                size: 32, color: locked ? d.color.withOpacity(.5) : d.color),
            const SizedBox(width: 8),
            Expanded(
              child: Text(d.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: locked ? Colors.white70 : Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: d.pct,
          minHeight: 8,
          backgroundColor: Colors.white12,
          valueColor: AlwaysStoppedAnimation(d.color),
        ),
        const SizedBox(height: 6),
        Text(
          d.unlocked
              ? 'Desbloqueado'
              : '${(d.pct * 100).toStringAsFixed(0)}% • ${d.requirementLabel}',
          style: TextStyle(
            fontSize: 11,
            color: d.unlocked ? d.color : Colors.white70,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

// Roadmap support structures
enum _Tier { base, intermedio, avanzado, finalTier }

class _RoadmapWorldEntry {
  final int order;
  final String label;
  final String subtitle;
  final List<String> ids; // underlying world IDs that compose this roadmap node
  final _Tier tier;
  const _RoadmapWorldEntry({
    required this.order,
    required this.label,
    required this.subtitle,
    required this.ids,
    required this.tier,
  });
}

class _ProgressScreen extends StatelessWidget {
  final ContentLoader loader;
  const _ProgressScreen({required this.loader});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<LoadedWorldRef>>(
      future: loader.loadWorlds(),
      builder: (context, wSnap) {
        return FutureBuilder<List<Challenge>>(
          future: loader.loadAllChallenges(),
          builder: (context, cSnap) {
            final worlds = wSnap.data ?? [];
            final challenges = cSnap.data ?? [];
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Progreso de Mundos',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  // Reuse existing roadmap builder from parent via Inherited? Not available, so duplicate minimal logic:
                  _ProgressRoadmap(worlds: worlds, challenges: challenges),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _ProgressRoadmap extends StatelessWidget {
  final List<LoadedWorldRef> worlds;
  final List<Challenge> challenges;
  const _ProgressRoadmap({required this.worlds, required this.challenges});

  @override
  Widget build(BuildContext context) {
    // To avoid duplicating large roadmap definition, we instantiate a temp state class? Simpler: copy same list.
    final entries = <_RoadmapWorldEntry>[
      const _RoadmapWorldEntry(
          order: 0,
          label: '🏞️ Caverna del Saber',
          subtitle: 'Origen del Código',
          ids: ['world0'],
          tier: _Tier.base),
      const _RoadmapWorldEntry(
          order: 1,
          label: '🌲 Bosque Lógico',
          subtitle: 'Fundamentos',
          ids: ['world1_js', 'world1_php'],
          tier: _Tier.base),
      const _RoadmapWorldEntry(
          order: 2,
          label: '🏰 Castillo de los Objetos',
          subtitle: 'POO & Abstracción',
          ids: ['world2'],
          tier: _Tier.base),
      const _RoadmapWorldEntry(
          order: 3,
          label: '🌀 Laberinto Numérico',
          subtitle: 'Matemáticas & Estructuras',
          ids: ['world3'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 4,
          label: '🏕️ Valle del Frontend',
          subtitle: 'Web Básico',
          ids: ['world4'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 5,
          label: '⛏️ Minas de la Persistencia',
          subtitle: 'Backend & BDs',
          ids: ['world5'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 6,
          label: '🏙️ Ciudad de Componentes',
          subtitle: 'Frontend Avanzado',
          ids: ['world6'],
          tier: _Tier.intermedio),
      const _RoadmapWorldEntry(
          order: 7,
          label: '🗼 Torre del Arquitecto',
          subtitle: 'Ingeniería Software',
          ids: ['world7'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 8,
          label: '🔥 Muro de Fuego',
          subtitle: 'Seguridad',
          ids: ['world8'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 9,
          label: '☁️ Reino de las Nubes',
          subtitle: 'DevOps & Cloud',
          ids: ['world9'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 10,
          label: '⚡ Laboratorio Prohibido',
          subtitle: 'IA / ML',
          ids: ['world10'],
          tier: _Tier.avanzado),
      const _RoadmapWorldEntry(
          order: 11,
          label: '👑 Trono Gran Arquitecto',
          subtitle: 'Meta Final',
          ids: ['final'],
          tier: _Tier.finalTier),
    ];
    final map = {for (final w in worlds) w.id: w};
    // Requisitos de desbloqueo secuenciales (porcentaje requerido del mundo anterior)
    // Ajustables: clave = orden del mundo actual, valor = % requerido del mundo anterior
    final Map<int, int> unlockRequirements = {
      1: 30, // Mundo 1 requiere 30% del Mundo 0
      2: 40,
      3: 45,
      4: 50,
      5: 55,
      6: 60,
      7: 60,
      8: 65,
      9: 70,
      10: 75,
      11: 80, // Final requiere 80% del anterior
    };
    return LayoutBuilder(
      builder: (context, constraints) {
        int columns = 3;
        if (constraints.maxWidth < 560) {
          columns = 1;
        } else if (constraints.maxWidth < 820)
          columns = 2;
        else if (constraints.maxWidth > 1200) columns = 4;
        const gap = 18.0;
        final itemWidth =
            (constraints.maxWidth - (columns - 1) * gap) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (int i = 0; i < entries.length; i++)
              SizedBox(
                width: itemWidth,
                child: _ProgressCard(
                  entry: entries[i],
                  existing: map,
                  challenges: challenges,
                  prevEntry: i > 0 ? entries[i - 1] : null,
                  requiredPct: unlockRequirements[entries[i].order],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final _RoadmapWorldEntry entry;
  final Map<String, LoadedWorldRef> existing;
  final List<Challenge> challenges;
  final _RoadmapWorldEntry? prevEntry; // para calcular desbloqueo secuencial
  final int? requiredPct; // % requerido del mundo anterior
  const _ProgressCard({
    required this.entry,
    required this.existing,
    required this.challenges,
    this.prevEntry,
    this.requiredPct,
  });
  @override
  Widget build(BuildContext context) {
    double progress = _computeEntryProgress(entry);
    // Temporal: todos desbloqueados mientras llenamos contenido
    final tierColor = switch (entry.tier) {
      _Tier.base => const Color(0xFF2ecc71),
      _Tier.intermedio => const Color(0xFF3498db),
      _Tier.avanzado => const Color(0xFFe67e22),
      _Tier.finalTier => const Color(0xFFf39c12),
    };
    return GestureDetector(
      onTap: () {
        // Mundo 0 abre introducción; otros llevan al listado de misiones
        if (entry.order == 0) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World0IntroScreen()),
          );
        } else if (entry.order == 1) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World1FundamentalsScreen()),
          );
        } else if (entry.order == 2) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const World2OOPScreen(),
            ),
          );
        } else if (entry.order == 3) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const World3NumericScreen(),
            ),
          );
        } else if (entry.order == 4) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const World4FrontendScreen(),
            ),
          );
        } else if (entry.order == 5) {
          // Open Mundo 5 dedicated screen directly from Progress
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World5Screen()),
          );
        } else if (entry.order == 6) {
          // Open Mundo 6 dedicated screen directly from Progress
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const World6Screen()),
          );
        } else if (entry.order == 7) {
          // Open Mundo 7 dedicated screen directly from Progress (fixed variant)
          Navigator.of(context).push(
            MaterialPageRoute(
                builder: (_) => const World7ArchitectureScreenFixed()),
          );
        } else {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => WorldListScreen(
                loader: ContentLoader(),
                filterWorldId: entry.ids.isNotEmpty ? entry.ids.first : null,
              ),
            ),
          );
        }
      },
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: 1,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: tierColor.withOpacity(.6), width: 1.2),
            color: const Color(0xFF1E1E1E),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(entry.label,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(entry.subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.white70)),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  minHeight: 8,
                  value: progress.clamp(0.0, 1.0),
                  backgroundColor: Colors.white12,
                  valueColor: AlwaysStoppedAnimation(tierColor),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'Progreso',
                      style: TextStyle(fontSize: 10, color: Colors.white60),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${(progress * 100).toStringAsFixed(0)}%',
                      style: TextStyle(
                          fontSize: 11,
                          color: tierColor,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _computeEntryProgress(_RoadmapWorldEntry e) {
    // Mundo 0 progress (introducción) - 11 módulos
    if (e.order == 0) {
      const int modules = 11; // ajustar si se añaden/quitan módulos del Mundo 0
      int completed = 0;
      for (int i = 1; i <= modules; i++) {
        final pid = 'world0:m$i:practice';
        if (AppState().attempts[pid]?.any((a) => a.attempt.completed) == true) {
          completed++;
        }
      }
      return modules == 0 ? 0.0 : completed / modules;
    }
    // Mundo 1 progress - 5 módulos
    if (e.order == 1) {
      const int modules =
          5; // actualizar si cambia el conteo real de módulos Mundo 1
      int completed = 0;
      for (int i = 1; i <= modules; i++) {
        final pid = 'world1:m$i:practice';
        if (AppState().attempts[pid]?.any((a) => a.attempt.completed) == true) {
          completed++;
        }
      }
      return modules == 0 ? 0.0 : completed / modules;
    }
    // Mundo 2 progress - ahora 13 módulos (incluye 2.11, 2.12, 2.13)
    if (e.order == 2) {
      const int modules = 13; // antes: 10
      int completed = 0;
      for (int i = 1; i <= modules; i++) {
        final pid = 'world2:m$i:practice';
        if (AppState().attempts[pid]?.any((a) => a.attempt.completed) == true) {
          completed++;
        }
      }
      return modules == 0 ? 0.0 : completed / modules;
    }

    double sum = 0.0;
    int counted = 0;
    for (final id in e.ids) {
      final ref = existing[id];
      if (ref != null) {
        final total = ref.challengeIds.length;
        if (total > 0) {
          final solved = ref.challengeIds.where((cid) {
            final atts = AppState().attempts[cid];
            return atts != null && atts.any((a) => a.attempt.completed);
          }).length;
          sum += solved / total;
          counted++;
        }
      }
    }
    return counted == 0 ? 0.0 : (sum / counted);
  }
}

class _SettingsScreen extends StatefulWidget {
  final VoidCallback onStateChanged;
  const _SettingsScreen({required this.onStateChanged});

  @override
  State<_SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<_SettingsScreen> {
  String? _exported;
  bool _busy = false;
  final _importCtrl = TextEditingController();

  Future<void> _doExport() async {
    setState(() => _busy = true);
    try {
      final json = await PersistenceService('.persist').export(AppState());
      setState(() => _exported = json);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Exportación completada')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error exportando: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _doImport() async {
    final txt = _importCtrl.text.trim();
    if (txt.isEmpty) return;
    setState(() => _busy = true);
    try {
      await PersistenceService('.persist').importFromJson(AppState(), txt);
      widget.onStateChanged();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Importación completada')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error importando: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmReset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Resetear Progreso'),
        content: const Text(
            'Esto borrará todo tu progreso local. ¿Estás seguro? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Resetear'))
        ],
      ),
    );
    if (ok == true) _resetAll();
  }

  Future<void> _resetAll() async {
    setState(() => _busy = true);
    try {
      AppState().reset();
      await PersistenceService('.persist').save(AppState());
      widget.onStateChanged();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Progreso reseteado')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resetWorld0() async {
    setState(() => _busy = true);
    try {
      AppState().resetByPrefix('world0:');
      await PersistenceService('.persist').save(AppState());
      widget.onStateChanged();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Mundo 0 reseteado')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmResetWorld0() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Resetear Mundo 0'),
        content: const Text(
            'Esto borrará solo el progreso del Mundo 0 (módulos y boss). ¿Continuar?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Resetear'))
        ],
      ),
    );
    if (ok == true) _resetWorld0();
  }

  Future<void> _resetAchievements() async {
    setState(() => _busy = true);
    try {
      AppState().resetAchievements();
      await PersistenceService('.persist').save(AppState());
      widget.onStateChanged();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Logros reseteados')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmResetAchievements() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Resetear Logros'),
        content: const Text(
            'Volverá los logros a estado inicial (borra intentos, racha y mastery). No cambia tu XP/level.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Resetear'))
        ],
      ),
    );
    if (ok == true) _resetAchievements();
  }

  Future<void> _resetByPrefix(String prefix, String label) async {
    setState(() => _busy = true);
    try {
      AppState().resetByPrefix(prefix);
      await PersistenceService('.persist').save(AppState());
      widget.onStateChanged();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('$label reseteado')));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmResetPrefix(String prefix, String label) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Resetear $label'),
        content: Text('Borrará solo el progreso de $label. ¿Continuar?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Resetear'))
        ],
      ),
    );
    if (ok == true) _resetByPrefix(prefix, label);
  }

  @override
  void dispose() {
    _importCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 900;
            final buttons = [
              ElevatedButton.icon(
                icon: const Icon(Icons.download),
                onPressed: _busy ? null : _doExport,
                label: const Text('Exportar Progreso'),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.upload),
                onPressed: _busy ? null : _doImport,
                label: const Text('Importar Progreso'),
              ),
              ElevatedButton.icon(
                onPressed: _busy ? null : _confirmResetWorld0,
                icon: const Icon(Icons.restart_alt),
                label: const Text('Reset Mundo 0'),
              ),
              ElevatedButton.icon(
                onPressed: _busy ? null : _confirmResetAchievements,
                icon: const Icon(Icons.emoji_events),
                label: const Text('Reset Logros'),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade700),
                icon: const Icon(Icons.delete_forever),
                onPressed: _busy ? null : _confirmReset,
                label: const Text('Reset Total'),
              ),
            ];
            if (isNarrow) {
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children:
                    buttons.map((b) => SizedBox(width: 220, child: b)).toList(),
              );
            }
            return Row(
              children: [
                for (int i = 0; i < buttons.length; i++) ...[
                  SizedBox(width: 200, child: buttons[i]),
                  if (i != buttons.length - 1) const SizedBox(width: 16),
                ],
              ],
            );
          }),
          const SizedBox(height: 20),
          const Text('Resets por mundo:',
              style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world0:', 'Mundo 0'),
                child: const Text('Reset Mundo 0'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world1', 'Mundo 1'),
                child: const Text('Reset Mundo 1'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world2', 'Mundo 2'),
                child: const Text('Reset Mundo 2'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world3', 'Mundo 3'),
                child: const Text('Reset Mundo 3'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world4', 'Mundo 4'),
                child: const Text('Reset Mundo 4'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world5', 'Mundo 5'),
                child: const Text('Reset Mundo 5'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world6', 'Mundo 6'),
                child: const Text('Reset Mundo 6'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world7', 'Mundo 7'),
                child: const Text('Reset Mundo 7'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world8', 'Mundo 8'),
                child: const Text('Reset Mundo 8'),
              ),
              ElevatedButton(
                onPressed: _busy
                    ? null
                    : () => _confirmResetPrefix('world9', 'Mundo 9'),
                child: const Text('Reset Mundo 9'),
              ),
            ],
          ),
          const SizedBox(height: 30),
          if (_exported != null) ...[
            const Text('JSON Exportado:',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                border: Border.all(color: Colors.white24),
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(_exported!,
                  style: const TextStyle(fontSize: 11, height: 1.2)),
            ),
            const SizedBox(height: 24),
          ],
          const Text('Importar (pega JSON abajo):'),
          const SizedBox(height: 8),
          TextField(
            controller: _importCtrl,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: '{...}',
              border: OutlineInputBorder(),
              filled: true,
            ),
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

// Removed particle background for a cleaner static home screen.
