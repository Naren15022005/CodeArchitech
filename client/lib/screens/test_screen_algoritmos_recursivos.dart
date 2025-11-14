import 'package:flutter/material.dart';
import '../services/progress_tracker.dart';

class TestAlgoritmosRecursivosScreen extends StatefulWidget {
  final String submoduleKey;
  const TestAlgoritmosRecursivosScreen(
      {super.key, this.submoduleKey = 'Algoritmos Recursivos Matemáticos'});
  @override
  State<TestAlgoritmosRecursivosScreen> createState() =>
      _TestAlgoritmosRecursivosScreenState();
}

class _QuizQuestion {
  final String q;
  final List<String> options;
  final int answerIdx;
  const _QuizQuestion(this.q, this.options, this.answerIdx);
}

class _TestAlgoritmosRecursivosScreenState
    extends State<TestAlgoritmosRecursivosScreen> {
  final List<_QuizQuestion> _questions = const [
    _QuizQuestion('¿Cuál es la definición recursiva del factorial n!?',
        ['n! = n * (n-1)!', 'n! = n + (n-1)!', 'n! = n^2', 'n! = n! - 1'], 0),
    _QuizQuestion(
        '¿Por qué la implementación recursiva simple de Fibonacci es ineficiente?',
        [
          'Porque genera llamadas redundantes y exploración exponencial',
          'Porque utiliza demasiada memoria para iterar',
          'Porque requiere multiplicaciones grandes',
          'Porque no es definida para n>50'
        ],
        0),
    _QuizQuestion(
        '¿Cuál es la complejidad temporal de la solución recursiva de Torres de Hanói?',
        ['O(n)', 'O(n log n)', 'O(n^2)', 'O(2^n)'],
        3),
  ];

  int _index = 0;
  int? _selected;
  int _score = 0;

  void _next() {
    if (_selected == null) return;
    if (_selected == _questions[_index].answerIdx) _score++;
    // update progress proportional to answered questions
    final answered = _index + 1;
    final prog = answered / _questions.length;
    ProgressTracker.setSubmoduleProgress(widget.submoduleKey, prog);

    setState(() {
      _selected = null;
      if (_index < _questions.length - 1)
        _index++;
      else
        _showResult();
    });
  }

  void _prev() {
    if (_index == 0) return;
    setState(() {
      _index--;
      _selected = null;
    });
  }

  void _showResult() {
    ProgressTracker.setSubmoduleProgress(widget.submoduleKey, 1.0);
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              backgroundColor: const Color(0xFF121212),
              title: const Text('Resultado',
                  style: TextStyle(color: Colors.white)),
              content: Text('Obtuviste $_score de ${_questions.length}',
                  style: const TextStyle(color: Colors.white70)),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Cerrar'))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_index];
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Examen — Algoritmos Recursivos'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Pregunta ${_index + 1} de ${_questions.length}',
              style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 12),
          Text(q.q,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...List.generate(q.options.length, (i) {
            return RadioListTile<int>(
              value: i,
              groupValue: _selected,
              onChanged: (v) => setState(() => _selected = v),
              title: Text(q.options[i],
                  style: const TextStyle(color: Colors.white70)),
              activeColor: const Color(0xFFAB47BC),
            );
          }),
          const Spacer(),
          Row(children: [
            TextButton(
                onPressed: _prev,
                child: const Text('Anterior',
                    style: TextStyle(color: Colors.white70))),
            const Spacer(),
            ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFAB47BC)),
                child: Text(_index == _questions.length - 1
                    ? 'Finalizar'
                    : 'Siguiente'))
          ])
        ]),
      ),
    );
  }
}
