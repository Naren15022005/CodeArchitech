import 'package:flutter/material.dart';

/// Exam for "Arreglos (Arrays) y Strings" submodule.
class TestEstructurasDatosExam extends StatefulWidget {
  const TestEstructurasDatosExam({Key? key}) : super(key: key);

  @override
  State<TestEstructurasDatosExam> createState() =>
      _TestEstructurasDatosExamState();
}

class _TestEstructurasDatosExamState extends State<TestEstructurasDatosExam> {
  final List<_QuizQuestion> _questions = const [
    _QuizQuestion('¿Qué propiedad permite acceso aleatorio en un array?',
        ['Head pointer', 'Indexing', 'Next pointer', 'Tail pointer'], 1),
    _QuizQuestion(
        '¿Cuál es la complejidad típica de acceso por índice en un array?',
        ['O(n)', 'O(log n)', 'O(1)', 'O(n log n)'],
        2),
    _QuizQuestion(
        '¿Cuál operación es O(n) en strings/arrays en general?',
        [
          'Leer elemento por índice',
          'Concatenación (sin optimización)',
          'Asignación por índice',
          'Comparación de referencias'
        ],
        1),
    _QuizQuestion(
        '¿Cuál de los siguientes es un requisito para usar búsqueda binaria?',
        [
          'Array debe ser circular',
          'Array debe ser ordenado',
          'Array debe ser immutable',
          'Array debe contener enteros'
        ],
        1),
    _QuizQuestion(
        'Si `arr.length == n`, ¿cuál es el índice del último elemento?',
        ['n', 'n-1', '1', '0'],
        1),
    _QuizQuestion(
        'Al concatenar muchas cadenas en un bucle sin optimización, la complejidad puede ser:',
        ['O(n)', 'O(n log n)', 'O(n^2)', 'O(1)'],
        2),
    _QuizQuestion(
        'En una linked list, acceder al elemento i tiene complejidad aproximadamente:',
        ['O(1)', 'O(log n)', 'O(i)', 'O(n^2)'],
        2),
    _QuizQuestion(
        '¿Qué técnica evita copias repetidas al construir grandes strings?',
        [
          'Usar slices',
          'Usar StringBuilder/Buffer',
          'Asignar por índice',
          'Usar recursion'
        ],
        1),
  ];

  int _current = 0;
  late List<int?> _answers;
  bool _showResult = false;

  @override
  void initState() {
    super.initState();
    _answers = List.filled(_questions.length, null);
  }

  void _next() {
    if (_current < _questions.length - 1) {
      setState(() => _current++);
    } else {
      setState(() => _showResult = true);
    }
  }

  void _restart() {
    setState(() {
      _current = 0;
      _showResult = false;
      _answers = List.filled(_questions.length, null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return _showResult ? _resultView() : _questionView();
  }

  Widget _questionView() {
    final q = _questions[_current];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Pregunta ${_current + 1} de ${_questions.length}',
            style: const TextStyle(color: Colors.white70, fontSize: 15)),
        const SizedBox(height: 18),
        Text(q.question,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        for (int i = 0; i < q.options.length; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            child: RadioListTile<int>(
              value: i,
              groupValue: _answers[_current],
              onChanged: (val) => setState(() => _answers[_current] = val),
              title: Text(q.options[i],
                  style: const TextStyle(color: Colors.white)),
              activeColor: const Color(0xFFAB47BC),
              tileColor: Colors.white10,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
          ),
        const Spacer(),
        Row(
          children: [
            if (_current > 0)
              TextButton(
                  onPressed: () => setState(() => _current--),
                  child: const Text('Anterior')),
            const Spacer(),
            ElevatedButton(
              onPressed: _answers[_current] != null ? _next : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFAB47BC),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(_current == _questions.length - 1
                  ? 'Finalizar'
                  : 'Siguiente'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _resultView() {
    int correct = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctIndex) correct++;
    }
    final percent =
        (_questions.isEmpty ? 0 : (correct / _questions.length * 100)).round();
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(percent >= 70 ? Icons.emoji_events : Icons.error_outline,
              color: percent >= 70 ? Colors.amber : Colors.redAccent, size: 56),
          const SizedBox(height: 12),
          Text(percent >= 70 ? '¡Aprobado!' : 'Sigue practicando',
              style: TextStyle(
                  color: percent >= 70 ? Colors.amber : Colors.redAccent,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text('Respuestas correctas: $correct de ${_questions.length}',
              style: const TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 8),
          Text('Puntaje: $percent%',
              style: const TextStyle(color: Colors.white70, fontSize: 15)),
          const SizedBox(height: 28),
          ElevatedButton.icon(
            icon: const Icon(Icons.refresh),
            label: const Text('Reintentar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E1E1E),
              foregroundColor: const Color(0xFFAB47BC),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              side: const BorderSide(color: Color(0xFFAB47BC)),
            ),
            onPressed: _restart,
          ),
        ],
      ),
    );
  }
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  const _QuizQuestion(this.question, this.options, this.correctIndex);
}
