import 'package:flutter/material.dart';

class TestScreenGrafos extends StatefulWidget {
  const TestScreenGrafos({super.key});

  @override
  State<TestScreenGrafos> createState() => _TestScreenGrafosState();
}

class _TestScreenGrafosState extends State<TestScreenGrafos> {
  final List<_QuizQuestion> _questions = [
    const _QuizQuestion(
      '¿Qué es un vértice en un grafo?',
      [
        'Un punto o nodo que representa un objeto',
        'Una conexión entre dos aristas',
        'El peso de una arista',
        'Un ciclo en el grafo',
      ],
      0,
    ),
    const _QuizQuestion(
      '¿Cuál es la diferencia principal entre un grafo dirigido y uno no dirigido?',
      [
        'En el dirigido las aristas tienen dirección',
        'El dirigido no tiene vértices',
        'El no dirigido tiene pesos',
        'El no dirigido no puede tener ciclos',
      ],
      0,
    ),
    const _QuizQuestion(
      '¿Qué estructura de datos se usa típicamente para BFS?',
      [
        'Cola (queue)',
        'Pila (stack)',
        'Árbol binario',
        'Lista ordenada',
      ],
      0,
    ),
  ];

  int _current = 0;
  List<int?> _answers = [];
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
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Examen: Grafos'),
        backgroundColor: const Color(0xFF121212),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: _showResult ? _resultView() : _questionView(),
      ),
    );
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
              onChanged: (val) {
                setState(() => _answers[_current] = val);
              },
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
                child: const Text('Anterior'),
              ),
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
    final percent = (correct / _questions.length * 100).round();
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            percent >= 70 ? Icons.emoji_events : Icons.error_outline,
            color: percent >= 70 ? Colors.amber : Colors.redAccent,
            size: 60,
          ),
          const SizedBox(height: 18),
          Text(
            percent >= 70 ? '¡Aprobado!' : 'Sigue practicando',
            style: TextStyle(
                color: percent >= 70 ? Colors.amber : Colors.redAccent,
                fontSize: 22,
                fontWeight: FontWeight.bold),
          ),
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
