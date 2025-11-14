import 'package:flutter/material.dart';

/// Submódulo 3.1.1 — Aritmética
/// Operaciones básicas, propiedades y algoritmos fundamentales
class World3SubmoduleAritmeticaScreen extends StatefulWidget {
  const World3SubmoduleAritmeticaScreen({super.key});

  @override
  State<World3SubmoduleAritmeticaScreen> createState() =>
      _World3SubmoduleAritmeticaScreenState();
}

class _World3SubmoduleAritmeticaScreenState
    extends State<World3SubmoduleAritmeticaScreen> {
  final Color accent = const Color(0xFFAB47BC);
  int _step = 0; // 0: teoría, 1: código, 2: quiz, 3: resultado
  late final List<_QuizQuestion> _quiz;
  late final List<int?> _answers;
  late final List<_CodeExercise> _codeExercises;
  late final List<String> _codeAnswers;
  double _score = 0;
  final double _threshold = 0.75;

  @override
  void initState() {
    super.initState();

    // Ejercicios de código para aritmética
    _codeExercises = [
      const _CodeExercise(
          title: 'Algoritmo de Euclides',
          description:
              'Implementa el algoritmo de Euclides para calcular el MCD de dos números',
          template:
              'def mcd(a, b):\n    while b != 0:\n        # Completa aquí\n        pass\n    return a',
          expectedAnswer: 'a, b = b, a % b',
          hint:
              'En cada iteración, reemplaza a por b y b por el resto de a dividido por b'),
      const _CodeExercise(
          title: 'Mínimo Común Múltiplo',
          description:
              'Calcula el MCM usando la relación: MCM(a,b) = (a*b) / MCD(a,b)',
          template:
              'def mcd(a, b):\n    while b != 0:\n        a, b = b, a % b\n    return a\n\ndef mcm(a, b):\n    return  # Completa aquí',
          expectedAnswer: '(a * b) // mcd(a, b)',
          hint:
              'Usa la fórmula MCM(a,b) = (a*b) / MCD(a,b). No olvides usar // para división entera'),
      const _CodeExercise(
          title: 'Verificar Número Primo',
          description:
              'Implementa una función eficiente para verificar si un número es primo',
          template:
              'def es_primo(n):\n    if n < 2:\n        return False\n    for i in range(2, # Completa aquí):\n        if n % i == 0:\n            return False\n    return True',
          expectedAnswer: 'int(n**0.5) + 1',
          hint:
              'Solo necesitas verificar divisores hasta la raíz cuadrada de n'),
    ];

    _codeAnswers = List.filled(_codeExercises.length, '');

    // Quiz de aritmética
    _quiz = [
      const _QuizQuestion(
          question: '¿Cuál es el MCD de 48 y 18?',
          options: ['2', '6', '9', '12'],
          correctIndex: 1,
          explanation:
              'MCD(48,18): 48=18×2+12, 18=12×1+6, 12=6×2+0. El MCD es 6'),
      const _QuizQuestion(
          question: 'Si MCD(a,b) = 6 y a×b = 180, ¿cuál es MCM(a,b)?',
          options: ['24', '30', '36', '42'],
          correctIndex: 1,
          explanation: 'MCM(a,b) = (a×b)/MCD(a,b) = 180/6 = 30'),
      const _QuizQuestion(
          question: '¿Cuál es el menor número primo mayor que 20?',
          options: ['21', '22', '23', '24'],
          correctIndex: 2,
          explanation: '21=3×7, 22=2×11, 23 es primo, 24=2³×3'),
      const _QuizQuestion(
          question: 'En la división 127 ÷ 15, ¿cuál es el resto?',
          options: ['2', '7', '8', '12'],
          correctIndex: 0,
          explanation: '127 = 15×8 + 2, por lo tanto el resto es 2'),
      const _QuizQuestion(
          question: '¿Cuántos números primos hay entre 1 y 20?',
          options: ['7', '8', '9', '10'],
          correctIndex: 1,
          explanation:
              'Los primos entre 1 y 20 son: 2, 3, 5, 7, 11, 13, 17, 19 (8 números)'),
      const _QuizQuestion(
          question: 'Si a ≡ 5 (mod 3), ¿cuál de estos puede ser el valor de a?',
          options: ['14', '15', '16', '17'],
          correctIndex: 0,
          explanation:
              '14 ÷ 3 = 4 resto 2, 15 ÷ 3 = 5 resto 0, 16 ÷ 3 = 5 resto 1, 17 ÷ 3 = 5 resto 2. Solo 14 ≡ 2 (mod 3)'),
      const _QuizQuestion(
          question: '¿Cuál es la suma de los dígitos de 2⁵ × 3² × 5³?',
          options: ['12', '15', '18', '21'],
          correctIndex: 0,
          explanation:
              '2⁵ × 3² × 5³ = 32 × 9 × 125 = 36000. Suma de dígitos: 3+6+0+0+0 = 9'),
      const _QuizQuestion(
          question: 'En base 8, ¿cuánto es 25₈ en base 10?',
          options: ['19', '20', '21', '22'],
          correctIndex: 2,
          explanation: '25₈ = 2×8¹ + 5×8⁰ = 16 + 5 = 21'),
      const _QuizQuestion(
          question: '¿Cuál es el MCD de 0 y cualquier número entero n ≠ 0?',
          options: ['0', '1', 'n', '|n|'],
          correctIndex: 3,
          explanation: 'Por definición, MCD(0,n) = |n| para cualquier n ≠ 0'),
      const _QuizQuestion(
          question: 'Si p es primo y p|ab, entonces:',
          options: ['p|a y p|b', 'p|a o p|b', 'p no divide a ninguno', 'p²|ab'],
          correctIndex: 1,
          explanation:
              'Lema de Euclides: si un primo p divide un producto ab, entonces p divide al menos uno de los factores'),
    ];

    _answers = List.filled(_quiz.length, null);
  }

  void _nextStep() {
    if (_step < 3) {
      setState(() => _step++);
      if (_step == 3) _submitQuiz();
    }
  }

  void _submitQuiz() {
    final correct = _answers
        .asMap()
        .entries
        .where((e) => e.value == _quiz[e.key].correctIndex)
        .length;

    _score = correct / _quiz.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Aritmética'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildProgressIndicator(),
          Expanded(child: _buildCurrentStep()),
          if (_step < 3) _buildNextButton(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    final steps = ['Teoría', 'Código', 'Quiz', 'Resultado'];
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: steps.asMap().entries.map((entry) {
          final isActive = entry.key <= _step;
          final isCurrentStep = entry.key == _step;
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? accent : Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
                border: isCurrentStep
                    ? Border.all(color: Colors.white, width: 2)
                    : null,
              ),
              child: Text(
                entry.value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.grey,
                  fontWeight:
                      isCurrentStep ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_step) {
      case 0:
        return _buildTheorySection();
      case 1:
        return _buildCodeSection();
      case 2:
        return _buildQuizSection();
      case 3:
        return _buildResultSection();
      default:
        return const SizedBox();
    }
  }

  Widget _buildTheorySection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildBasicOperations(),
          const SizedBox(height: 24),
          _buildProperties(),
          const SizedBox(height: 24),
          _buildAlgorithms(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent, accent.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Aritmética Básica',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Operaciones fundamentales, propiedades numéricas y algoritmos básicos',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicOperations() {
    return _buildSection(
      'Operaciones Básicas',
      [
        _buildConcept(
          'Suma y Resta',
          'Operaciones fundamentales con números enteros y decimales',
          'a + b = c\na - b = d',
        ),
        _buildConcept(
          'Multiplicación',
          'Producto de números y propiedades distributivas',
          'a × b = c\na × (b + c) = a × b + a × c',
        ),
        _buildConcept(
          'División',
          'División exacta y división con resto',
          'a ÷ b = c resto r\na = b × c + r',
        ),
      ],
    );
  }

  Widget _buildProperties() {
    return _buildSection(
      'Propiedades Aritméticas',
      [
        _buildConcept(
          'Propiedades de la Suma',
          'Conmutativa, asociativa e identidad',
          'a + b = b + a\n(a + b) + c = a + (b + c)\na + 0 = a',
        ),
        _buildConcept(
          'Propiedades de la Multiplicación',
          'Conmutativa, asociativa y distributiva',
          'a × b = b × a\n(a × b) × c = a × (b × c)\na × 1 = a',
        ),
      ],
    );
  }

  Widget _buildAlgorithms() {
    return _buildSection(
      'Algoritmos Básicos',
      [
        _buildConcept(
          'Máximo Común Divisor (MCD)',
          'Algoritmo de Euclides para encontrar el MCD',
          'MCD(48, 18) = MCD(18, 12) = MCD(12, 6) = 6',
        ),
        _buildConcept(
          'Mínimo Común Múltiplo (MCM)',
          'Relación entre MCD y MCM',
          'MCM(a,b) = (a × b) ÷ MCD(a,b)',
        ),
        _buildConcept(
          'Números Primos',
          'Números divisibles solo por 1 y por sí mismos',
          'Ejemplos: 2, 3, 5, 7, 11, 13, 17, 19...',
        ),
      ],
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }

  Widget _buildConcept(String title, String description, String example) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              example,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ejercicios de Programación',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 16),
          ..._codeExercises.asMap().entries.map((entry) {
            return _buildCodeExercise(entry.key, entry.value);
          }),
        ],
      ),
    );
  }

  Widget _buildCodeExercise(int index, _CodeExercise exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${index + 1}. ${exercise.title}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            exercise.description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              exercise.template,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontFamily: 'monospace',
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            onChanged: (value) => _codeAnswers[index] = value,
            style:
                const TextStyle(color: Colors.white, fontFamily: 'monospace'),
            decoration: InputDecoration(
              hintText: 'Escribe tu código aquí...',
              hintStyle: const TextStyle(color: Colors.grey),
              fillColor: Colors.black.withOpacity(0.3),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: accent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: accent, width: 2),
              ),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 8),
          Text(
            'Pista: ${exercise.hint}',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.amber,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizSection() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _quiz.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Quiz de Aritmética',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: accent,
              ),
            ),
          );
        }
        return _buildQuizQuestion(index - 1);
      },
    );
  }

  Widget _buildQuizQuestion(int index) {
    final question = _quiz[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${index + 1}. ${question.question}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          ...question.options.asMap().entries.map((entry) {
            final isSelected = _answers[index] == entry.key;
            return GestureDetector(
              onTap: () => setState(() => _answers[index] = entry.key),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color:
                      isSelected ? accent.withOpacity(0.3) : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? accent : Colors.grey.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected ? accent : Colors.transparent,
                        border: Border.all(color: accent),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check,
                              size: 14, color: Colors.white)
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        entry.value,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildResultSection() {
    final passed = _score >= _threshold;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: passed
                    ? [Colors.green, Colors.green.withOpacity(0.7)]
                    : [Colors.red, Colors.red.withOpacity(0.7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Icon(
                  passed ? Icons.check_circle : Icons.cancel,
                  size: 64,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                Text(
                  passed ? '¡Felicidades!' : 'Sigue practicando',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Puntuación: ${(_score * 100).round()}%',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  passed
                      ? 'Has completado exitosamente el módulo de Aritmética'
                      : 'Revisa los conceptos e inténtalo de nuevo',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ..._quiz.asMap().entries.map((entry) {
            final userAnswer = _answers[entry.key];
            final isCorrect = userAnswer == entry.value.correctIndex;
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isCorrect ? Colors.green : Colors.red,
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isCorrect ? Icons.check_circle : Icons.cancel,
                        color: isCorrect ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${entry.key + 1}. ${entry.value.question}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (userAnswer != null)
                    Text(
                      'Tu respuesta: ${entry.value.options[userAnswer]}',
                      style: TextStyle(
                        color: isCorrect ? Colors.green : Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  Text(
                    'Respuesta correcta: ${entry.value.options[entry.value.correctIndex]}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    entry.value.explanation,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    final stepNames = [
      'Continuar a Código',
      'Continuar a Quiz',
      'Ver Resultados'
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _nextStep,
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            stepNames[_step],
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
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
