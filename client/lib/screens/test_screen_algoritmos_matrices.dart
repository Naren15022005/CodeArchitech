import 'package:flutter/material.dart';
import '../services/progress_tracker.dart';

class TestAlgoritmosMatricesScreen extends StatefulWidget {
  final String submoduleKey;
  const TestAlgoritmosMatricesScreen(
      {super.key, this.submoduleKey = 'Algoritmos sobre Matrices'});
  @override
  State<TestAlgoritmosMatricesScreen> createState() =>
      _TestAlgoritmosMatricesScreenState();
}

class _QuizQuestion {
  final String q;
  final List<String> options;
  final int answerIdx;
  const _QuizQuestion(this.q, this.options, this.answerIdx);
}

class _TestAlgoritmosMatricesScreenState
    extends State<TestAlgoritmosMatricesScreen> {
  final List<_QuizQuestion> _questions = const [
    _QuizQuestion(
        '¿Cuál es la complejidad de la multiplicación de matrices naive para matrices n x n?',
        ['O(n)', 'O(n^2)', 'O(n^3)', 'O(log n)'],
        2),
    _QuizQuestion(
        '¿Cuál es el resultado de transponer una matriz A?',
        [
          'Intercambiar filas por columnas',
          'Multiplicar por su inversa',
          'Ordenar sus filas',
          'Calcular determinante'
        ],
        0),
    _QuizQuestion(
        '¿Es posible transponer in-place una matriz no cuadrada?',
        [
          'Sí, siempre',
          'No, en general no sin memoria adicional',
          'Sí, usando swap de pointers',
          'Solo si es identidad'
        ],
        1),
  ];

  int _index = 0;
  int? _selected;
  int _score = 0;

  void _next() {
    if (_selected == null) return;
    if (_selected == _questions[_index].answerIdx) _score++;
    // update progress: proportion of questions answered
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
    // mark complete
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
        title: const Text('Examen — Algoritmos sobre Matrices'),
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
