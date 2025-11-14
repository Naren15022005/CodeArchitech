import 'package:flutter/material.dart';
import '../services/content_loader.dart';
import '../models/challenge.dart';
import '../services/evaluator.dart';
import '../services/persistence.dart';
import '../state/app_state.dart';
import '../screens/world3_numeric_screen.dart';
import 'world5_screen.dart';
import 'world6_screen.dart';

class WorldListScreen extends StatefulWidget {
  final ContentLoader loader;
  final String? filterWorldId; // mostrar sólo un mundo si se especifica
  const WorldListScreen({super.key, required this.loader, this.filterWorldId});

  @override
  State<WorldListScreen> createState() => _WorldListScreenState();
}

class _WorldListScreenState extends State<WorldListScreen> {
  late Future<List<Challenge>> _future;
  late Future<List<LoadedWorldRef>> _worldsFuture;

  @override
  void initState() {
    super.initState();
    _future = widget.loader.loadAllChallenges();
    _worldsFuture = widget.loader.loadWorlds();
  }

  @override
  Widget build(BuildContext context) {
    final helper =
        _WorldUiBuilder(this, () => mounted ? setState(() {}) : null);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Retos (Prototype)'),
        actions: [
          IconButton(
            tooltip: 'Perfil',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
            icon: const Icon(Icons.person_outline),
          ),
          Builder(builder: (context) {
            final user = AppState().user;
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Text(
                    'Lv ${user.level}  XP ${user.xp}/${user.xpToNext}  🔥${user.streak}',
                    style: const TextStyle(fontSize: 12)),
              ),
            );
          })
        ],
      ),
      body: FutureBuilder<List<Challenge>>(
        future: _future,
        builder: (context, chSnap) {
          if (chSnap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final challenges = chSnap.data ?? [];
          return FutureBuilder<List<LoadedWorldRef>>(
            future: _worldsFuture,
            builder: (context, wSnap) {
              if (wSnap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              final worlds = wSnap.data ?? [];
              if (worlds.isEmpty) {
                return helper.flatChallengeList(challenges);
              }
              // Si hay filtro, mostrar sólo esa sección
              if (widget.filterWorldId != null) {
                final w = worlds.firstWhere(
                  (ww) => ww.id == widget.filterWorldId,
                  orElse: () => worlds.first,
                );
                // If opening Mundo 5, show the world section which navigates into the
                // dedicated `World5Screen` (keeps UI consistent with other worlds)
                if (w.id == 'world5') {
                  return ListView(
                    children: [
                      helper.worldSection(w, challenges),
                      const SizedBox(height: 40),
                    ],
                  );
                }
                return ListView(
                  children: [
                    helper.worldSection(w, challenges),
                    const SizedBox(height: 40),
                  ],
                );
              } else {
                return ListView(
                  children: [
                    for (final w in worlds) helper.worldSection(w, challenges),
                    const SizedBox(height: 40),
                  ],
                );
              }
            },
          );
        },
      ),
      floatingActionButton: FutureBuilder<List<Challenge>>(
        future: _future,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const SizedBox.shrink();
          final list = snapshot.data!;
          if (list.isEmpty) return const SizedBox.shrink();
          final app = AppState();
          final nextId = app.recommendNext(list);
          Challenge next;
          try {
            next = list.firstWhere((c) => c.id == nextId);
          } catch (_) {
            next = list.first; // fallback if not found
          }
          return FloatingActionButton.extended(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => ChallengeDetailScreen(challenge: next),
            )),
            label: Text('Siguiente sugerido: ${next.id}'),
            icon: const Icon(Icons.bolt),
          );
        },
      ),
    );
  }
}

class _WorldUiBuilder {
  final _WorldListScreenState state;
  final VoidCallback trigger;
  _WorldUiBuilder(this.state, this.trigger);

  Widget flatChallengeList(List<Challenge> challenges) {
    return ListView.builder(
      itemCount: challenges.length,
      itemBuilder: (context, i) => challengeTile(challenges[i]),
    );
  }

  Widget worldSection(LoadedWorldRef world, List<Challenge> all) {
    final items = all.where((c) => world.challengeIds.contains(c.id)).toList();
    items.sort((a, b) => a.id.compareTo(b.id));
    final app = AppState();
    int solved = 0;
    for (final ch in items) {
      final attempts = app.attempts[ch.id];
      if (attempts != null && attempts.any((a) => a.attempt.completed)) {
        solved++;
      }
    }
    final progress = items.isEmpty ? 0.0 : solved / items.length;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Card(
        elevation: 1,
        child: InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: () {
            if (world.id == 'world3') {
              Navigator.of(state.context).push(
                MaterialPageRoute(builder: (_) => const World3NumericScreen()),
              );
            } else if (world.id == 'world5') {
              // Open Mundo 5 main world screen (keeps consistent UX)
              Navigator.of(state.context).push(
                MaterialPageRoute(builder: (_) => const World5Screen()),
              );
            } else if (world.id == 'world6') {
              // Open Mundo 6 main world screen
              Navigator.of(state.context).push(
                MaterialPageRoute(builder: (_) => const World6Screen()),
              );
            } else {
              // default: do nothing (list of challenges already visible)
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(world.id,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: Colors.grey.shade200,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('${(progress * 100).toStringAsFixed(0)}%'),
                  ],
                ),
                const SizedBox(height: 8),
                ...items.map(challengeTile),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget challengeTile(Challenge ch) {
    final app = AppState();
    final attempts = app.attempts[ch.id] ?? [];
    final solved = attempts.any((a) => a.attempt.completed);
    return ListTile(
      dense: true,
      leading: solved
          ? const Icon(Icons.check_circle, color: Colors.green)
          : const Icon(Icons.radio_button_unchecked),
      title: Text(ch.title),
      subtitle: Text('${ch.id} • XP ${ch.baseXp} • Dif ${ch.difficulty}'),
      onTap: () => Navigator.of(state.context)
          .push(
            MaterialPageRoute(
              builder: (_) => ChallengeDetailScreen(challenge: ch),
            ),
          )
          .then((_) => trigger()),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppState();
    final user = app.user;
    final attempts = app.attempts;
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text('Jugador: ${user.name}',
                style: Theme.of(context).textTheme.titleMedium),
            Text('Ruta: ${user.route}'),
            Text('Nivel: ${user.level}'),
            Text('XP: ${user.xp}/${user.xpToNext}'),
            Text('Streak: ${user.streak}'),
            const SizedBox(height: 16),
            const Text('Mastery por tag:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: user.skillMastery.entries
                  .map((e) => Chip(label: Text('${e.key}: ${e.value}%')))
                  .toList(),
            ),
            const SizedBox(height: 16),
            const Text('Historial de intentos:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            ...attempts.entries
                .expand((entry) => entry.value.map((r) => ListTile(
                      title: Text(entry.key),
                      subtitle: Text(
                          'Correctness ${(r.attempt.correctness * 100).toInt()}%  XP ${r.attempt.xpAwarded}'),
                    ))),
          ],
        ),
      ),
    );
  }
}

class ChallengeDetailScreen extends StatelessWidget {
  final Challenge challenge;
  const ChallengeDetailScreen({super.key, required this.challenge});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(challenge.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(challenge.statement),
              const SizedBox(height: 16),
              if (challenge.options.isNotEmpty)
                ElevatedButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => McqRunnerScreen(challenge: challenge),
                    ),
                  ),
                  child: const Text('Resolver (MCQ)'),
                ),
              if (challenge.tests.isNotEmpty) ...[
                const Divider(),
                const Text('Tests:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                ...challenge.tests.map((t) => Text(
                    '> input=${t.input} => ${t.isError ? 'ERROR' : t.output}')),
                const SizedBox(height: 8),
                if (challenge.type == ChallengeType.coding)
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => CodingRunnerScreen(
                                challenge: challenge,
                              )),
                    ),
                    child: const Text('Abrir Coding Runner'),
                  ),
              ],
              if (challenge.hints.isNotEmpty) ...[
                const Divider(),
                const Text('Hints:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                ...challenge.hints.map((h) => Text(
                    '- ${h.text} (penalty ${(h.penaltyPercent * 100).toInt()}%)')),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class McqRunnerScreen extends StatefulWidget {
  final Challenge challenge;
  const McqRunnerScreen({super.key, required this.challenge});

  @override
  State<McqRunnerScreen> createState() => _McqRunnerScreenState();
}

class _McqRunnerScreenState extends State<McqRunnerScreen> {
  int? selectedIndex;
  bool submitted = false;
  late ChallengeEvaluator evaluator;
  int xp = 0;
  double correctness = 0;
  List<ChallengeHint> usedHints = [];
  AttemptResult? result;

  @override
  void initState() {
    super.initState();
    evaluator = ChallengeEvaluator();
  }

  void _submit() {
    if (submitted) return;
    final opts = widget.challenge.options;
    if (opts.isEmpty) return;
    final correctOptionIndex = opts.indexWhere((o) => o.correct);
    correctness = (selectedIndex != null && selectedIndex == correctOptionIndex)
        ? 1.0
        : 0.0;
    final app = AppState();
    result = app.registerAttempt(
      challenge: widget.challenge,
      correctness: correctness,
      usedHints: usedHints,
    );
    // Persist asynchronously
    Future.microtask(() => PersistenceService('.persist').save(AppState()));
    xp = result!.xpAwarded;
    setState(() => submitted = true);
  }

  void _useHint() {
    if (widget.challenge.hints.isEmpty) return;
    // For prototype: just take first hint if not already used.
    final first = widget.challenge.hints.first;
    if (!usedHints.contains(first)) {
      setState(() => usedHints.add(first));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.challenge;
    return Scaffold(
      appBar: AppBar(title: Text('MCQ: ${ch.title}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ch.statement),
                    const SizedBox(height: 16),
                    ...ch.options.asMap().entries.map((e) {
                      final idx = e.key;
                      final opt = e.value;
                      final selected = selectedIndex == idx;
                      Color? color;
                      if (submitted) {
                        if (opt.correct) {
                          color = Colors.green.shade200;
                        } else if (selected) color = Colors.red.shade200;
                      } else if (selected) {
                        color = Colors.blue.shade100;
                      }
                      return Card(
                        color: color,
                        child: ListTile(
                          title: Text(opt.value),
                          onTap: submitted
                              ? null
                              : () => setState(() => selectedIndex = idx),
                        ),
                      );
                    }),
                    const SizedBox(height: 12),
                    if (ch.hints.isNotEmpty && usedHints.isEmpty && !submitted)
                      TextButton.icon(
                        onPressed: _useHint,
                        icon: const Icon(Icons.lightbulb_outline),
                        label: const Text('Usar hint (-penalización)'),
                      ),
                    if (usedHints.isNotEmpty)
                      Text('Hints usados: ${usedHints.length}',
                          style: const TextStyle(fontStyle: FontStyle.italic)),
                  ],
                ),
              ),
            ),
            const Divider(),
            if (!submitted)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: selectedIndex != null ? _submit : null,
                      child: const Text('Enviar'),
                    ),
                  ),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      'Resultado: ${correctness == 1 ? 'Correcto' : 'Incorrecto'}'),
                  Text('XP ganado: $xp'),
                  Text(
                      'Nivel: ${AppState().user.level}  XP ${AppState().user.xp}/${AppState().user.xpToNext}'),
                  Text('Streak: ${AppState().user.streak}'),
                  if (usedHints.isNotEmpty)
                    Text(
                        'Penalizaciones por hints aplicadas (${usedHints.length}).'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Volver'),
                  )
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class CodingRunnerScreen extends StatefulWidget {
  final Challenge challenge;
  const CodingRunnerScreen({super.key, required this.challenge});

  @override
  State<CodingRunnerScreen> createState() => _CodingRunnerScreenState();
}

class _CodingRunnerScreenState extends State<CodingRunnerScreen> {
  late List<TextEditingController> _controllers;
  bool submitted = false;
  AttemptResult? result;
  double correctness = 0;

  @override
  void initState() {
    super.initState();
    _controllers = widget.challenge.tests
        .map((_) => TextEditingController())
        .toList(growable: false);
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (submitted) return;
    final tests = widget.challenge.tests;
    int passed = 0;
    for (int i = 0; i < tests.length; i++) {
      final t = tests[i];
      final userOut = _controllers[i].text.trim();
      if (t.isError) {
        // Expect user writes the word ERROR (case-insensitive) to indicate exception
        if (userOut.toUpperCase() == 'ERROR') passed++;
      } else {
        if (userOut == t.output.trim()) passed++;
      }
    }
    correctness = tests.isEmpty ? 0 : passed / tests.length;
    final app = AppState();
    result = app.registerAttempt(
        challenge: widget.challenge, correctness: correctness);
    Future.microtask(() => PersistenceService('.persist').save(AppState()));
    setState(() => submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.challenge;
    return Scaffold(
      appBar: AppBar(title: Text('Coding: ${ch.title}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: ch.tests.length,
                itemBuilder: (context, i) {
                  final t = ch.tests[i];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Test ${i + 1}: input = ${t.input}'),
                          Text('Esperado: ' + (t.isError ? 'ERROR' : t.output)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _controllers[i],
                            enabled: !submitted,
                            decoration: const InputDecoration(
                              labelText: 'Tu salida (o ERROR)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const Divider(),
            if (!submitted)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Evaluar'),
                ),
              )
            else ...[
              Text(
                  'Correctitud: ${(correctness * 100).toStringAsFixed(0)}%  XP ${result?.xpAwarded ?? 0}'),
              Text(
                  'Nivel: ${AppState().user.level}  XP ${AppState().user.xp}/${AppState().user.xpToNext}'),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver'),
              )
            ]
          ],
        ),
      ),
    );
  }
}
