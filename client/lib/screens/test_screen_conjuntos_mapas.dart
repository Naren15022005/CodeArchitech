import 'package:flutter/material.dart';

/// Exam for "Conjuntos y Mapas" submodule.
class TestConjuntosMapasExam extends StatefulWidget {
  const TestConjuntosMapasExam({Key? key}) : super(key: key);

  @override
  State<TestConjuntosMapasExam> createState() => _TestConjuntosMapasExamState();
}

class _TestConjuntosMapasExamState extends State<TestConjuntosMapasExam> {
  final List<_QuizQuestion> _questions = const [
    _QuizQuestion('¿Qué operación produce los elementos que están en A o en B?',
        ['Intersección', 'Diferencia', 'Unión', 'Producto cartesiano'], 2),
    _QuizQuestion(
        '¿Qué estructura suele usarse para implementar sets con acceso promedio O(1)?',
        ['Árbol binario', 'Tabla hash', 'Lista enlazada', 'Heap'],
        1),
    _QuizQuestion(
        'En hashing, ¿qué es el "load factor" (factor de carga)?',
        [
          'Capacidad total',
          'Número de colisiones',
          'n / capacity (número de elementos dividido por capacidad)',
          'Tamaño de la clave'
        ],
        2),
    _QuizQuestion(
        '¿Cuál es una estrategia de resolución de colisiones?',
        [
          'Merge sort',
          'Chaining (encadenamiento)',
          'Binary search',
          'Memoization'
        ],
        1),
    _QuizQuestion(
        '¿Qué técnica intenta encontrar otra celda disponible en la tabla cuando ocurre una colisión?',
        [
          'Chaining',
          'Direccionamiento abierto (probing)',
          'Rehashing completo',
          'Ordenamiento'
        ],
        1),
    _QuizQuestion(
        '¿Cuál afirmación es verdadera sobre colisiones?',
        [
          'No afectan el rendimiento',
          'Siempre se evitan',
          'Se manejan con distintas estrategias que afectan rendimiento',
          'No existen en tablas bien diseñadas'
        ],
        2),
    _QuizQuestion('¿Qué operación devuelve verdadero si A está contenido en B?',
        ['A ∪ B', 'A ⊂ B (subconjunto)', 'A \ B', 'A ∩ B'], 1),
    _QuizQuestion(
        '¿Qué se debe mejorar para reducir colisiones en una tabla hash?',
        [
          'Disminuir capacidad',
          'Elegir una mejor función hash / aumentar capacidad',
          'Eliminar elementos',
          'Usar listas enlazadas únicamente'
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
