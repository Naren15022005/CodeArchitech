import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';

/// Submódulo 3.1.3 — Lógica Matemática
/// Proposiciones, conectores lógicos, tablas de verdad, cuantificadores y aplicaciones
class World3SubmoduleLogicaMatematicaScreen extends StatefulWidget {
  const World3SubmoduleLogicaMatematicaScreen({super.key});

  @override
  State<World3SubmoduleLogicaMatematicaScreen> createState() =>
      _World3SubmoduleLogicaMatematicaScreenState();
}

class _World3SubmoduleLogicaMatematicaScreenState
    extends State<World3SubmoduleLogicaMatematicaScreen> {
  final Color accent = const Color(0xFFAB47BC);
  int _step = 0; // 0: teoría, 1: código, 2: quiz, 3: resultado
  late final List<_QuizQuestion> _quiz;
  late final List<int?> _answers;
  late final List<_CodeExercise> _codeExercises;
  late final List<String> _codeAnswers;
  double _score = 0;
  final double _threshold = 0.75;
  AttemptResult? _result;

  @override
  void initState() {
    super.initState();

    // Ejercicios de código para lógica matemática
    _codeExercises = [
      const _CodeExercise(
          title: 'Implementar función de implicación lógica',
          description: 'Implementa una función que evalúe la implicación p → q',
          template: 'def implicacion(p, q):\n    # Tu código aquí\n    return',
          expectedAnswer: 'not p or q',
          hint: 'La implicación p → q es equivalente a ¬p ∨ q'),
      const _CodeExercise(
          title: 'Evaluar fórmula con De Morgan',
          description: 'Implementa la ley de De Morgan: ¬(p ∧ q) ≡ (¬p ∨ ¬q)',
          template:
              'def de_morgan_and(p, q):\n    # Implementa ¬(p ∧ q)\n    return',
          expectedAnswer: 'not p or not q',
          hint: 'Aplicar negación a la conjunción y luego distribuir'),
      const _CodeExercise(
          title: 'Verificar satisfacibilidad',
          description:
              'Implementa una función que verifique si una fórmula (p ∧ q) → r es satisfacible',
          template:
              'def es_satisfacible(p, q, r):\n    # Evalúa (p ∧ q) → r\n    return',
          expectedAnswer: 'not (p and q) or r',
          hint:
              'Usa la equivalencia de implicación y evalúa la fórmula completa'),
    ];

    _codeAnswers = List<String>.filled(_codeExercises.length, '');

    _quiz = [
      const _QuizQuestion(
          text:
              '¿Cuál es el valor de verdad de la proposición "Si llueve, entonces el suelo está mojado" cuando llueve y el suelo está seco?',
          options: [
            'Verdadero',
            'Falso',
            'Indeterminado',
            'No es una proposición'
          ],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'La negación de "Todos los estudiantes aprobaron" es:',
          options: [
            'Ningún estudiante aprobó',
            'Algunos estudiantes no aprobaron',
            'Existe al menos un estudiante que no aprobó',
            'La mayoría de estudiantes no aprobaron'
          ],
          correctIndex: 2),
      const _QuizQuestion(
          text: '¿Cuál de las siguientes es una tautología?',
          options: ['p ∧ ¬p', 'p ∨ ¬p', 'p → ¬p', 'p ↔ ¬p'],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'La fórmula ¬(p ∧ q) es equivalente a:',
          options: ['¬p ∧ ¬q', '¬p ∨ ¬q', 'p ∨ q', '¬p → ¬q'],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'Si p es verdadero y q es falso, entonces p → q es:',
          options: ['Verdadero', 'Falso', 'Indeterminado', 'No aplicable'],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'La proposición ∀x(P(x) → Q(x)) significa:',
          options: [
            'Existe un x tal que si P(x) entonces Q(x)',
            'Para todo x, si P(x) entonces Q(x)',
            'Para algún x, P(x) y Q(x) son verdaderos',
            'P(x) implica Q(x) para algún x'
          ],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'Una contradicción es una fórmula que:',
          options: [
            'Es siempre verdadera',
            'Es siempre falsa',
            'Puede ser verdadera o falsa',
            'No tiene valor de verdad'
          ],
          correctIndex: 1),
      const _QuizQuestion(
          text: '¿Cuál es la negación de ∃x P(x)?',
          options: ['∃x ¬P(x)', '∀x ¬P(x)', '¬∃x ¬P(x)', '∀x P(x)'],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'En validación de algoritmos, una precondición es:',
          options: [
            'Lo que debe ser cierto después de ejecutar el algoritmo',
            'Lo que debe ser cierto antes de ejecutar el algoritmo',
            'Una condición que siempre es falsa',
            'Una condición opcional'
          ],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'La bicondicional p ↔ q es verdadera cuando:',
          options: [
            'p y q tienen diferentes valores de verdad',
            'p y q tienen el mismo valor de verdad',
            'p es verdadero y q es falso',
            'p es falso y q es verdadero'
          ],
          correctIndex: 1),
    ];
    _answers = List<int?>.filled(_quiz.length, null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('3.1.3 Lógica Matemática'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _step == 0
            ? _buildTheory()
            : _step == 1
                ? _buildCodeExercises()
                : _step == 2
                    ? _buildQuiz()
                    : _buildResult(),
      ),
    );
  }

  Widget _buildTheory() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _headerCard(),
        const SizedBox(height: 16),
        _sectionCard('Mapa Conceptual', [
          'Proposiciones: enunciados con valor de verdad definido.',
          'Conectores lógicos: herramientas para combinar proposiciones.',
          'Tablas de verdad: métodos sistemáticos de evaluación.',
          'Implicaciones y equivalencias: relaciones fundamentales entre proposiciones.',
          'Leyes de De Morgan: transformaciones de negaciones complejas.',
          'Cuantificadores: expresión de universalidad y existencia.',
          'Aplicaciones algorítmicas: precondiciones, postcondiciones y verificación.',
        ]),

        // FUNDAMENTOS DE PROPOSICIONES
        _sectionCard('Proposiciones y Valor de Verdad', [
          'Una proposición es un enunciado declarativo que puede ser verdadero o falso, pero no ambos.',
          '',
          'Características:',
          '• Claridad: debe ser inequívoca',
          '• Verificabilidad: se puede determinar su valor de verdad',
          '• Objetividad: no depende de opiniones personales',
          '',
          'Ejemplos válidos:',
          '• "2 + 3 = 5" (verdadero)',
          '• "París está en Alemania" (falso)',
          '• "El programa termina en tiempo finito" (verificable)',
          '',
          'No son proposiciones:',
          '• Preguntas: "¿Qué hora es?"',
          '• Órdenes: "Cierra la puerta"',
          '• Expresiones subjetivas: "Esta pizza está deliciosa"',
        ]),

        _exampleCard(children: [
          const Text('Proposiciones en Programación',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('p: "El array está ordenado"'),
          _bullet('q: "n > 0"'),
          _bullet('r: "El algoritmo encontró la solución"'),
        ]),

        // CONECTORES LÓGICOS
        _sectionCard('Conectores Lógicos Fundamentales', [
          'Los conectores permiten construir proposiciones complejas a partir de proposiciones simples.',
          '',
          'Negación (¬):',
          '• ¬p es verdadero cuando p es falso',
          '• ¬p es falso cuando p es verdadero',
          '',
          'Conjunción (∧):',
          '• p ∧ q es verdadero solo cuando ambos p y q son verdaderos',
          '• Corresponde al "y" lógico',
          '',
          'Disyunción (∨):',
          '• p ∨ q es falso solo cuando ambos p y q son falsos',
          '• Corresponde al "o" inclusivo',
          '',
          'Implicación (→):',
          '• p → q es falso solo cuando p es verdadero y q es falso',
          '• Se lee "si p entonces q"',
          '• Equivalente a ¬p ∨ q',
          '',
          'Bicondicional (↔):',
          '• p ↔ q es verdadero cuando p y q tienen el mismo valor de verdad',
          '• Se lee "p si y solo si q"',
          '• Equivalente a (p → q) ∧ (q → p)',
        ]),

        // TABLAS DE VERDAD
        _sectionCard('Tablas de Verdad y Evaluación Sistemática', [
          'Una tabla de verdad muestra todos los posibles valores de una fórmula lógica.',
          '',
          'Construcción paso a paso:',
          '1. Identificar todas las variables proposicionales',
          '2. Determinar número de filas: 2^n donde n es número de variables',
          '3. Enumerar todas las combinaciones posibles',
          '4. Evaluar subfórmulas de adentro hacia afuera',
          '5. Calcular el valor final de la fórmula',
          '',
          'Tipos de fórmulas:',
          '• Tautología: siempre verdadera (ej: p ∨ ¬p)',
          '• Contradicción: siempre falsa (ej: p ∧ ¬p)',
          '• Contingencia: a veces verdadera, a veces falsa',
        ]),

        _exampleCard(children: [
          const Text('Tabla para p → (q ∨ r)',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('p | q | r | q∨r | p→(q∨r)'),
          _bullet('V | V | V |  V  |   V'),
          _bullet('V | V | F |  V  |   V'),
          _bullet('V | F | V |  V  |   V'),
          _bullet('V | F | F |  F  |   F'),
          _bullet('F | V | V |  V  |   V'),
          _bullet('F | V | F |  V  |   V'),
          _bullet('F | F | V |  V  |   V'),
          _bullet('F | F | F |  F  |   V'),
        ]),

        // IMPLICACIONES Y EQUIVALENCIAS
        _sectionCard('Implicaciones y Equivalencias Lógicas', [
          'Dos fórmulas son lógicamente equivalentes si tienen la misma tabla de verdad.',
          '',
          'Equivalencias fundamentales:',
          '• Leyes conmutativas: p ∧ q ≡ q ∧ p, p ∨ q ≡ q ∨ p',
          '• Leyes asociativas: (p ∧ q) ∧ r ≡ p ∧ (q ∧ r)',
          '• Leyes distributivas: p ∧ (q ∨ r) ≡ (p ∧ q) ∨ (p ∧ r)',
          '• Leyes de idempotencia: p ∧ p ≡ p, p ∨ p ≡ p',
          '• Leyes de absorción: p ∧ (p ∨ q) ≡ p, p ∨ (p ∧ q) ≡ p',
          '',
          'Equivalencias de implicación:',
          '• p → q ≡ ¬p ∨ q',
          '• p → q ≡ ¬q → ¬p (contrapositiva)',
          '• ¬(p → q) ≡ p ∧ ¬q',
          '',
          'Equivalencias de bicondicional:',
          '• p ↔ q ≡ (p → q) ∧ (q → p)',
          '• p ↔ q ≡ (p ∧ q) ∨ (¬p ∧ ¬q)',
        ]),

        // LEYES DE DE MORGAN
        _sectionCard('Leyes de De Morgan y Transformación de Negaciones', [
          'Las leyes de De Morgan son herramientas fundamentales para transformar negaciones complejas.',
          '',
          'Formulación:',
          '• ¬(p ∧ q) ≡ ¬p ∨ ¬q',
          '• ¬(p ∨ q) ≡ ¬p ∧ ¬q',
          '',
          'Interpretación:',
          '• La negación de una conjunción es la disyunción de las negaciones',
          '• La negación de una disyunción es la conjunción de las negaciones',
          '',
          'Aplicaciones prácticas:',
          '• Simplificación de expresiones booleanas',
          '• Transformación de condiciones en programación',
          '• Optimización de consultas en bases de datos',
          '',
          'Extensión a múltiples variables:',
          '• ¬(p ∧ q ∧ r) ≡ ¬p ∨ ¬q ∨ ¬r',
          '• ¬(p ∨ q ∨ r) ≡ ¬p ∧ ¬q ∧ ¬r',
        ]),

        _exampleCard(children: [
          const Text('Aplicación en Código',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('¬(edad >= 18 ∧ licencia == válida)'),
          _bullet('≡ edad < 18 ∨ licencia != válida'),
          _bullet('if (edad < 18 || licencia != "válida") { rechazar(); }'),
        ]),

        // CUANTIFICADORES
        _sectionCard('Cuantificadores: Universal y Existencial', [
          'Los cuantificadores permiten expresar proposiciones sobre colecciones de objetos.',
          '',
          'Cuantificador Universal (∀):',
          '• ∀x P(x): "Para todo x, P(x) es verdadero"',
          '• Es verdadero si P(x) es verdadero para todos los elementos del dominio',
          '• Es falso si existe al menos un elemento donde P(x) es falso',
          '',
          'Cuantificador Existencial (∃):',
          '• ∃x P(x): "Existe un x tal que P(x) es verdadero"',
          '• Es verdadero si P(x) es verdadero para al menos un elemento',
          '• Es falso si P(x) es falso para todos los elementos del dominio',
          '',
          'Negaciones de cuantificadores:',
          '• ¬∀x P(x) ≡ ∃x ¬P(x)',
          '• ¬∃x P(x) ≡ ∀x ¬P(x)',
          '',
          'Cuantificadores múltiples:',
          '• ∀x ∃y P(x,y): "Para todo x existe un y tal que P(x,y)"',
          '• ∃x ∀y P(x,y): "Existe un x tal que para todo y, P(x,y)"',
          '• El orden importa: ∀x ∃y ≠ ∃y ∀x en general',
        ]),

        _exampleCard(children: [
          const Text('Cuantificadores en Estructuras de Datos',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet(
              '∀i (0 ≤ i < n → array[i] ≥ 0): "Todos los elementos son no negativos"'),
          _bullet(
              '∃i (array[i] == target): "El elemento target está en el array"'),
          _bullet(
              '∀i (0 ≤ i < n-1 → array[i] ≤ array[i+1]): "El array está ordenado"'),
        ]),

        // APLICACIONES ALGORÍTMICAS
        _sectionCard('Aplicación en Validación de Algoritmos', [
          'La lógica matemática es fundamental para verificar la correctitud de algoritmos.',
          '',
          'Especificación de algoritmos:',
          '• Precondición: condición que debe ser verdadera antes de ejecutar',
          '• Postcondición: condición que debe ser verdadera después de ejecutar',
          '• Invariante: condición que se mantiene durante la ejecución',
          '',
          'Ejemplo - Búsqueda Binaria:',
          '• Precondición: ∀i (0 ≤ i < n-1 → array[i] ≤ array[i+1])',
          '• Postcondición: (resultado != -1 → array[resultado] == target) ∧',
          '  (resultado == -1 → ∀i (0 ≤ i < n → array[i] ≠ target))',
          '',
          'Verificación de propiedades:',
          '• Terminación: ∀ entrada válida, el algoritmo termina',
          '• Correctitud parcial: si termina, produce resultado correcto',
          '• Correctitud total: terminación + correctitud parcial',
          '',
          'Técnicas de verificación:',
          '• Invariantes de bucle',
          '• Análisis de casos',
          '• Inducción matemática',
          '• Lógica de Hoare: {P} S {Q}',
        ]),

        _exampleCard(children: [
          const Text('Invariante de Ordenamiento Burbuja',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('Después de k iteraciones:'),
          _bullet('∀i (n-k ≤ i < n → array[i] está en posición final)'),
          _bullet('∀i,j (n-k ≤ i < j < n → array[i] ≤ array[j])'),
        ]),

        const SizedBox(height: 20),
        _cta('Ir a Ejercicios de Código', Icons.code,
            () => setState(() => _step = 1)),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildCodeExercises() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _title('Ejercicios de Código - Lógica Matemática'),
        _text(
            'Implementa las funciones solicitadas aplicando los conceptos de lógica matemática.'),
        const SizedBox(height: 20),
        for (int i = 0; i < _codeExercises.length; i++) _codeExerciseCard(i),
        const SizedBox(height: 20),
        _cta('Ir al Examen Final', Icons.quiz, () => setState(() => _step = 2)),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _codeExerciseCard(int index) {
    final exercise = _codeExercises[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withOpacity(.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ejercicio ${index + 1}: ${exercise.title}',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600, color: accent)),
          const SizedBox(height: 8),
          Text(exercise.description,
              style: const TextStyle(fontSize: 14, color: Colors.white70)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1117),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Plantilla:',
                    style: TextStyle(fontSize: 12, color: Colors.white54)),
                const SizedBox(height: 4),
                Text(exercise.template,
                    style: const TextStyle(
                        fontSize: 13,
                        fontFamily: 'monospace',
                        color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text('Pista: ${exercise.hint}',
              style: TextStyle(
                  fontSize: 12,
                  color: accent.withOpacity(0.7),
                  fontStyle: FontStyle.italic)),
          const SizedBox(height: 12),
          TextField(
            onChanged: (value) => _codeAnswers[index] = value,
            decoration: InputDecoration(
              hintText: 'Escribe tu respuesta aquí...',
              hintStyle: const TextStyle(color: Colors.white38),
              filled: true,
              fillColor: const Color(0xFF262626),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: accent.withOpacity(.5)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.white12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: accent),
              ),
            ),
            style:
                const TextStyle(color: Colors.white, fontFamily: 'monospace'),
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildQuiz() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        _title('Examen de Validación - Lógica Matemática'),
        _text(
            'Responde las preguntas basándote en la teoría estudiada. Necesitas ${(100 * _threshold).toStringAsFixed(0)}% para aprobar.'),
        const SizedBox(height: 12),
        for (int i = 0; i < _quiz.length; i++) _quizQuestion(i),
        const SizedBox(height: 20),
        _cta('Evaluar', Icons.check_circle,
            _answers.contains(null) ? null : () => _evaluate()),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _quizQuestion(int i) {
    final q = _quiz[i];
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withOpacity(.4)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: accent.withOpacity(0.3)),
          ),
          child: Text('${i + 1}. ${q.text}',
              style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.white)),
        ),
        for (int idx = 0; idx < q.options.length; idx++)
          _option(
            label: q.options[idx],
            selected: _answers[i] == idx,
            onTap: () => setState(() => _answers[i] = idx),
          ),
      ]),
    );
  }

  Widget _option(
      {required String label,
      required bool selected,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? accent.withOpacity(.22) : const Color(0xFF262626),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: selected ? accent : Colors.white12),
        ),
        child: Row(
          children: [
            Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
                size: 18, color: selected ? accent : Colors.white54),
            const SizedBox(width: 8),
            Expanded(
              child: Text(label,
                  style: const TextStyle(fontSize: 13, color: Colors.white70)),
            )
          ],
        ),
      ),
    );
  }

  void _evaluate() {
    int correctAnswers = 0;
    double codeScore = 0;

    // Evaluar respuestas de quiz
    for (var i = 0; i < _quiz.length; i++) {
      if (_answers[i] == _quiz[i].correctIndex) correctAnswers++;
    }

    // Evaluar ejercicios de código (simplificado - verificación de palabras clave)
    for (var i = 0; i < _codeExercises.length; i++) {
      final userAnswer = _codeAnswers[i].toLowerCase().trim();
      final expectedKeywords =
          _codeExercises[i].expectedAnswer.toLowerCase().split(' ');

      int keywordMatches = 0;
      for (final keyword in expectedKeywords) {
        if (userAnswer.contains(keyword)) keywordMatches++;
      }

      codeScore += keywordMatches / expectedKeywords.length;
    }

    // Calcular puntuación final (70% quiz, 30% código)
    final quizScore = correctAnswers / _quiz.length;
    final avgCodeScore =
        _codeExercises.isNotEmpty ? codeScore / _codeExercises.length : 0;
    _score = (quizScore * 0.7) + (avgCodeScore * 0.3);

    if (_score >= _threshold) {
      final ch = Challenge.fromMap({
        'id': 'world3:logica:exam',
        'title': 'Examen Lógica Matemática',
        'xp': 50,
      });
      _result = AppState().registerAttempt(challenge: ch, correctness: _score);
    }
    setState(() => _step = 3);
  }

  Widget _buildResult() {
    final passed = _score >= _threshold;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(passed ? Icons.celebration : Icons.refresh,
                size: 70, color: passed ? accent : Colors.orange),
            const SizedBox(height: 16),
            Text(passed ? '¡Examen Aprobado!' : 'Inténtalo de Nuevo',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Puntaje: ${(100 * _score).toStringAsFixed(0)}%',
                style: TextStyle(
                    fontSize: 14, color: accent, fontWeight: FontWeight.w600)),
            const SizedBox(height: 18),
            if (passed && _result != null)
              Text('+${_result!.xpAwarded} XP',
                  style: const TextStyle(
                      fontSize: 16,
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.bold)),
            const SizedBox(height: 28),
            _cta(passed ? 'Volver' : 'Reintentar',
                passed ? Icons.check : Icons.replay, () {
              if (passed) {
                Navigator.pop(context, true);
              } else {
                setState(() {
                  _answers.fillRange(0, _answers.length, null);
                  _codeAnswers.fillRange(0, _codeAnswers.length, '');
                  _score = 0;
                  _step = 2;
                });
              }
            })
          ],
        ),
      ),
    );
  }

  // Helper widgets
  Widget _title(String t) => Text(t,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  Widget _text(String t) => Text(t,
      style:
          const TextStyle(fontSize: 13.5, height: 1.35, color: Colors.white70));
  Widget _bullet(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('• ', style: TextStyle(color: Colors.white54)),
          Expanded(
              child: Text(text,
                  style: const TextStyle(
                      fontSize: 13, color: Colors.white70, height: 1.3))),
        ]),
      );

  Widget _headerCard() => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accent.withOpacity(.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Lógica Matemática',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700, color: accent)),
            const SizedBox(height: 10),
            const Text(
              'Fundamentos de razonamiento formal: proposiciones, conectores lógicos, tablas de verdad, cuantificadores y su aplicación en validación de algoritmos.',
              style: TextStyle(
                  fontSize: 13.5, height: 1.35, color: Colors.white70),
            ),
          ],
        ),
      );

  Widget _sectionCard(String title, List<String> lines) => Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withOpacity(.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600, color: accent)),
            const SizedBox(height: 10),
            for (final l in lines)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(l,
                    style: const TextStyle(
                        fontSize: 13, color: Colors.white70, height: 1.3)),
              ),
          ],
        ),
      );

  Widget _exampleCard({required List<Widget> children}) => Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF262626),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withOpacity(.25)),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: children),
      );

  Widget _cta(String label, IconData icon, VoidCallback? onTap) => SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: onTap,
          icon: Icon(icon, size: 18),
          style: FilledButton.styleFrom(
            backgroundColor: onTap == null ? Colors.grey : accent,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          label: Text(label,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: .3)),
        ),
      );
}

class _QuizQuestion {
  final String text;
  final List<String> options;
  final int correctIndex;
  const _QuizQuestion(
      {required this.text, required this.options, required this.correctIndex});
}

class _CodeExercise {
  final String title;
  final String description;
  final String template;
  final String expectedAnswer;
  final String hint;

  const _CodeExercise({
    required this.title,
    required this.description,
    required this.template,
    required this.expectedAnswer,
    required this.hint,
  });
}
