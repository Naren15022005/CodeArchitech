import 'package:flutter/material.dart';

class TestScreenMatricesVectores extends StatefulWidget {
  const TestScreenMatricesVectores({super.key});

  @override
  State<TestScreenMatricesVectores> createState() =>
      _TestScreenMatricesVectoresState();
}

class _TestScreenMatricesVectoresState
    extends State<TestScreenMatricesVectores> {
  final List<_QuizQuestion> _questions = [
    const _QuizQuestion(
      '¿Qué condición deben cumplir dos matrices para poder sumarse?',
      [
        'Tener el mismo número de filas y columnas',
        'Ser cuadradas',
        'Tener determinante distinto de cero',
        'Ser inversas entre sí'
      ],
      0,
    ),
    const _QuizQuestion(
      '¿Cuál es el resultado de multiplicar una matriz por un escalar?',
      [
        'Se suman los elementos',
        'Cada elemento se multiplica por el escalar',
        'Se obtiene la matriz identidad',
        'No es posible'
      ],
      1,
    ),
    const _QuizQuestion(
      '¿Cuál es el determinante de la matriz [[2,3],[1,4]]?',
      ['2', '5', '8', '2*4 - 3*1 = 5'],
      3,
    ),
    const _QuizQuestion(
      '¿Para qué sirve la matriz inversa?',
      [
        'Para sumar matrices',
        'Para resolver sistemas de ecuaciones',
        'Para calcular determinantes',
        'Para convertir una matriz en vector'
      ],
      1,
    ),
    const _QuizQuestion(
      '¿Qué transformación geométrica NO se representa con matrices?',
      ['Rotación', 'Traslación', 'Escalado', 'Derivada'],
      3,
    ),
    const _QuizQuestion(
      '¿Cómo se almacena una matriz 3x3 en memoria lineal?',
      [
        'Como una lista de 3 elementos',
        'Como una lista de 9 elementos',
        'Como una lista de 6 elementos',
        'No se puede almacenar'
      ],
      1,
    ),
    const _QuizQuestion(
      '¿Qué fórmula permite acceder al elemento (i, j) en un array lineal de una matriz de n columnas?',
      ['i + j', 'i * n + j', 'i * j', 'i + n * j'],
      1,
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
        title: const Text('Examen: Matrices y Vectores'),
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
