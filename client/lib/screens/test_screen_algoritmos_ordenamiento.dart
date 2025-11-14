import 'package:flutter/material.dart';

class TestAlgoritmosOrdenamientoScreen extends StatefulWidget {
  const TestAlgoritmosOrdenamientoScreen({super.key});
  @override
  State<TestAlgoritmosOrdenamientoScreen> createState() =>
      _TestAlgoritmosOrdenamientoScreenState();
}

class _QuizQuestion {
  final String q;
  final List<String> options;
  final int answerIdx;
  const _QuizQuestion(this.q, this.options, this.answerIdx);
}

class _TestAlgoritmosOrdenamientoScreenState
    extends State<TestAlgoritmosOrdenamientoScreen> {
  final List<_QuizQuestion> _questions = const [
    _QuizQuestion(
        '¿Cuál de estos algoritmos tiene complejidad O(n log n) en promedio?',
        ['Burbuja', 'Inserción', 'Merge Sort', 'Selección'],
        2),
    _QuizQuestion('¿Qué algoritmo es in-place y tiene peor caso O(n^2)?',
        ['Merge Sort', 'Quick Sort', 'Heap Sort', 'Counting Sort'], 1),
    _QuizQuestion(
        '¿Cuál es la característica principal de Selection Sort?',
        [
          'Realiza muchas escrituras',
          'Busca repetidamente el mínimo y lo coloca al inicio',
          'Es estable por defecto',
          'Usa memoria auxiliar grande'
        ],
        1),
  ];

  int _index = 0;
  int? _selected;
  int _score = 0;

  void _next() {
    if (_selected == null) return;
    if (_selected == _questions[_index].answerIdx) _score++;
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
        title: const Text('Examen — Algoritmos de Ordenamiento'),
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
