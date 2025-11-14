import 'package:flutter/material.dart';

/// Submódulo: Probabilidad y Estadística Básica
/// UI follows the same style as the Grafos exam screen: dark background,
/// clear theory section, and an exam that uses radio options and a result view.
class TestScreenProbabilidad extends StatefulWidget {
  /// `initialTab`: 0 = Theory (default), 1 = Exam
  const TestScreenProbabilidad({Key? key, this.initialTab = 0})
      : super(key: key);

  final int initialTab;

  @override
  State<TestScreenProbabilidad> createState() => _TestScreenProbabilidadState();
}

class _TestScreenProbabilidadState extends State<TestScreenProbabilidad> {
  late int _tabIndex; // 0 = Theory, 1 = Exam

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab;
    // Debug: log which tab was requested so we can verify navigation behavior
    // This will show in the Flutter console when the screen is pushed.
    // Remove or comment out after verification.
    // ignore: avoid_print
    print(
        'TestScreenProbabilidad.initState: initialTab=${widget.initialTab} _tabIndex=$_tabIndex');
  }

  @override
  void didUpdateWidget(covariant TestScreenProbabilidad oldWidget) {
    super.didUpdateWidget(oldWidget);
    // If the parent requested a different initial tab, follow it.
    if (oldWidget.initialTab != widget.initialTab) {
      _tabIndex = widget.initialTab;
      // ignore: avoid_print
      print(
          'TestScreenProbabilidad.didUpdateWidget: initialTab changed -> ${widget.initialTab}');
    }
  }

  @override
  Widget build(BuildContext context) {
    // ignore: avoid_print
    print('TestScreenProbabilidad.build: _tabIndex=$_tabIndex');
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Probabilidad y Estadística'),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => setState(() => _tabIndex = 0),
                    child: Text('Teoría',
                        style: TextStyle(
                            color: _tabIndex == 0
                                ? Colors.white
                                : Colors.white70)),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () => setState(() => _tabIndex = 1),
                    child: Text('Examen',
                        style: TextStyle(
                            color: _tabIndex == 1
                                ? Colors.white
                                : Colors.white70)),
                  ),
                ),
              ],
            ),
            const Divider(color: Colors.white10, height: 1),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: _tabIndex == 0 ? _theoryView() : TestProbExam(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _theoryView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Eventos y espacio muestral'),
          const SizedBox(height: 8),
          const Text(
            'Un espacio muestral (Omega) es el conjunto de todos los resultados posibles en un experimento aleatorio. '
            'Un evento es un subconjunto de Omega. Por ejemplo, al lanzar un dado, Omega = {1,2,3,4,5,6} y el evento "par" es {2,4,6}.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          _sectionTitle('Probabilidad condicional'),
          const SizedBox(height: 8),
          const Text(
            'La probabilidad condicional P(A|B) es la probabilidad de que ocurra A dado que B ya ocurrió: '
            'P(A|B) = P(A ∩ B) / P(B) si P(B) > 0. Esto se usa para actualizar creencias con nueva información.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          _sectionTitle('Distribuciones discretas'),
          const SizedBox(height: 8),
          const Text(
            'Distribución binomial: modela el número de éxitos en n ensayos independientes con probabilidad p de éxito en cada ensayo. '
            'La probabilidad de obtener k éxitos es C(n,k) * p^k * (1-p)^(n-k).\n\n'
            'Distribución uniforme discreta: cada resultado finito tiene la misma probabilidad. Por ejemplo, al lanzar un dado justo, cada cara tiene probabilidad 1/6.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          _sectionTitle('Medidas de tendencia y dispersión'),
          const SizedBox(height: 8),
          const Text(
            'Media (esperanza): promedio ponderado de los resultados. Para una variable discreta: '
            'mu = E[X] = sum x_i * P(X=x_i).\n\n'
            'Mediana: valor que separa la distribución en dos mitades iguales.\n\n'
            'Varianza: sigma^2 = E[(X - mu)^2]. Desviación estándar: sigma = sqrt(sigma^2).',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          _sectionTitle('Uso en algoritmos probabilísticos'),
          const SizedBox(height: 8),
          const Text(
            'Los conceptos anteriores se usan en algoritmos como sampling, Monte Carlo, algoritmos probabilísticos de aproximación y en modelos generativos. '
            'Por ejemplo, la probabilidad condicional es central en cadenas de Markov y en inferencia bayesiana.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 20),
          _sectionTitle('Ejercicios con enunciado y solución (resumida)'),
          const SizedBox(height: 8),
          _exercise(
            '1. Dado un dado justo, ¿cuál es la probabilidad de obtener exactamente dos caras de "6" en 3 lanzamientos?',
            'Es binomial con n=3, p=1/6. P(k=2)=C(3,2) * (1/6)^2 * (5/6)^1 = 3 * 1/36 * 5/6 = 15/216 = 5/72.',
          ),
          _exercise(
            '2. En una urna con 3 bolas rojas y 2 negras, ¿cuál es P(negra | extraer sin reemplazo tiene primera roja)?',
            'Si la primera fue roja, quedan 2 rojas y 2 negras: P(negra|primera roja)=2/4=1/2.',
          ),
          _exercise(
            '3. Calcular media y varianza de una distribución uniforme discreta sobre {1,2,3,4,5}.',
            'Media = 3. Varianza = E[X^2]-E[X]^2 = (1+4+9+16+25)/5 - 9 = 11 - 9 = 2. Desviación = sqrt(2).',
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(t,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      );

  Widget _exercise(String title, String solution) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white70, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(solution, style: const TextStyle(color: Colors.white60)),
          const SizedBox(height: 12),
        ],
      );
}

/// Exam widget used inside the Probabilidad screen. Reuses the same exam flow as Grafos.
class TestProbExam extends StatefulWidget {
  const TestProbExam({Key? key}) : super(key: key);

  @override
  State<TestProbExam> createState() => _TestProbExamState();
}

class _TestProbExamState extends State<TestProbExam> {
  final List<_QuizQuestion> _questions = const [
    _QuizQuestion('¿Cuál es P(A|B) si P(A∩B)=0.1 y P(B)=0.2?',
        ['0.1', '0.2', '0.5', '0.05'], 2),
    _QuizQuestion('Binomial: P(k successes) fórmula corresponde a',
        ['p^k', '\\binom{n}{k}p^k(1-p)^{n-k}', 'n*p', 'p/(1-p)'], 1),
    _QuizQuestion('La media de una distribución uniforme discreta de {1..n} es',
        ['(n+1)/2', 'n/2', '1', 'n'], 0),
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
