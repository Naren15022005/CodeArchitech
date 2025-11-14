import 'package:flutter/material.dart';

/// Submódulo 3.1.4 — Sistemas Numéricos (Avanzado)
/// Binario, octal, hexadecimal, conversiones, representación en computadores
class World3SistemasNumericosFullScreen extends StatefulWidget {
  const World3SistemasNumericosFullScreen({super.key});

  @override
  State<World3SistemasNumericosFullScreen> createState() =>
      _World3SistemasNumericosFullScreenState();
}

class _World3SistemasNumericosFullScreenState
    extends State<World3SistemasNumericosFullScreen> {
  final Color accent = const Color(0xFFAB47BC);
  int _step = 0; // 0: teoría, 1: examen, 2: resultado
  late final List<_QuizQuestion> _quiz;
  late final List<int?> _answers;
  double _score = 0;
  final double _threshold = 0.75;

  @override
  void initState() {
    super.initState();
    _quiz = [
      const _QuizQuestion(
          question: '¿Cuál es el valor decimal del número binario 1101₂?',
          options: ['11', '12', '13', '14'],
          correctIndex: 2,
          explanation: '1101₂ = 1×8 + 1×4 + 0×2 + 1×1 = 8+4+0+1 = 13.'),
      const _QuizQuestion(
          question:
              '¿Cuál es el resultado de convertir el número decimal 45 a hexadecimal?',
          options: ['2D', '23', '2F', '1C'],
          correctIndex: 0,
          explanation:
              '45 ÷ 16 = 2, resto 13. 13 en hexadecimal es D, por tanto 2D.'),
      const _QuizQuestion(
          question:
              '¿Qué representa el bit más significativo (MSB) en complemento a 2?',
          options: [
            'El valor absoluto',
            'El signo',
            'El exponente',
            'El decimal'
          ],
          correctIndex: 1,
          explanation:
              'En complemento a 2, el MSB indica el signo: 0 positivo, 1 negativo.'),
      const _QuizQuestion(
          question:
              '¿Cuál es la representación en binario de -5 usando 8 bits en complemento a 2?',
          options: ['11111011', '11110011', '10000101', '00000101'],
          correctIndex: 0,
          explanation:
              '5 en binario: 00000101. Inviertes los bits: 11111010, sumas 1: 11111011.'),
      const _QuizQuestion(
          question: '¿Cuál es el valor decimal del número hexadecimal 1A3?',
          options: ['419', '4190', '163', '256'],
          correctIndex: 0,
          explanation: '1A3 = 1×256 + 10×16 + 3×1 = 256+160+3 = 419.'),
      const _QuizQuestion(
          question: '¿Qué base utiliza el sistema octal?',
          options: ['2', '8', '10', '16'],
          correctIndex: 1,
          explanation: 'El sistema octal es base 8.'),
      const _QuizQuestion(
          question: '¿Cómo se representa 0.625 en binario?',
          options: ['0.101', '0.110', '0.011', '0.111'],
          correctIndex: 0,
          explanation: '0.625 = 0.5 + 0.125 = 0.1 + 0.01 = 0.101 en binario.'),
      const _QuizQuestion(
          question:
              '¿Cuál es la forma normalizada de punto flotante IEEE 754 para el número 6.25?',
          options: ['1.1001 × 2²', '1.1001 × 2³', '1.011 × 2²', '1.011 × 2³'],
          correctIndex: 2,
          explanation: '6.25 = 110.01₂ = 1.1001 × 2².'),
      const _QuizQuestion(
          question:
              '¿Qué problema puede ocurrir al representar fracciones como 1/3 en binario?',
          options: [
            'No se puede representar exactamente',
            'Se representa igual que en decimal',
            'No hay problema',
            'Se vuelve negativo'
          ],
          correctIndex: 0,
          explanation:
              '1/3 en binario es periódico: 0.010101... y no puede representarse exactamente.'),
      const _QuizQuestion(
          question: '¿Para qué sirve el complemento a 2 en computadores?',
          options: [
            'Sumar fracciones',
            'Representar números negativos',
            'Multiplicar más rápido',
            'Convertir a hexadecimal'
          ],
          correctIndex: 1,
          explanation:
              'El complemento a 2 permite representar y operar con números negativos en binario.'),
    ];
    _answers = List.filled(_quiz.length, null);
  }

  void _nextStep() {
    if (_step < 2) {
      setState(() => _step++);
      if (_step == 2) _submitQuiz();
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
        title: const Text('Sistemas Numéricos'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _buildCurrentStep()),
            if (_step < 2) _buildNextButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_step) {
      case 0:
        return _buildTheorySection();
      case 1:
        return _buildQuizSection();
      case 2:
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
          _sectionCard(
            title: 'Sistemas de Numeración: Binario, Octal, Hexadecimal',
            content:
                '''Los sistemas numéricos son fundamentales en computación y electrónica digital.

**Sistema Binario (Base 2):**
• Usa solo los dígitos 0 y 1.
• Cada posición representa una potencia de 2.
• Ejemplo: 1011₂ = 1×8 + 0×4 + 1×2 + 1×1 = 11.

**Sistema Octal (Base 8):**
• Usa los dígitos 0-7.
• Cada posición representa una potencia de 8.
• Ejemplo: 157₈ = 1×64 + 5×8 + 7×1 = 111.

**Sistema Hexadecimal (Base 16):**
• Usa los dígitos 0-9 y letras A-F (A=10, ..., F=15).
• Cada posición representa una potencia de 16.
• Ejemplo: 2F₁₆ = 2×16 + 15×1 = 47.

**Importancia:**
• Binario es el lenguaje nativo de los computadores.
• Octal y hexadecimal facilitan la lectura y escritura de grandes números binarios.
''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Conversiones entre Sistemas',
            content: '''**Decimal a Binario:**
• Divide el número entre 2, anota el residuo, repite con el cociente hasta llegar a 0. Lee los residuos de abajo hacia arriba.
• Ejemplo: 13₁₀ → 1101₂

**Binario a Decimal:**
• Multiplica cada bit por su potencia de 2 y suma.
• Ejemplo: 1101₂ = 1×8 + 1×4 + 0×2 + 1×1 = 13.

**Decimal a Octal/Hexadecimal:**
• Divide entre 8 o 16, anota residuos, lee de abajo hacia arriba.
• Ejemplo: 45₁₀ → 2D₁₆

**Binario a Octal/Hexadecimal:**
• Agrupa bits de 3 en 3 (octal) o 4 en 4 (hexadecimal) desde la derecha.
• Ejemplo: 11010110₂ → 326₈ o D6₁₆

**Ejercicio Dinámico:**
Convierte 101101₂ a decimal y hexadecimal.
''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Representación de Números en Computadores',
            content: '''**Signo y Magnitud:**
• El bit más significativo (MSB) indica el signo (0=positivo, 1=negativo).
• Ejemplo: 10000101₂ = -5 en signo y magnitud (8 bits).

**Complemento a 1:**
• Invierte todos los bits del número positivo.
• Ejemplo: 5 = 00000101 → 11111010 = -5 (complemento a 1).

**Complemento a 2:**
• Invierte los bits y suma 1.
• Ejemplo: 5 = 00000101 → 11111010 + 1 = 11111011 = -5 (complemento a 2).
• Permite sumar y restar números negativos de forma eficiente.

**Ventajas del Complemento a 2:**
• Solo hay un cero.
• Operaciones aritméticas más simples para hardware.

**Ejercicio Dinámico:**
Representa -13 en complemento a 2 usando 8 bits.
''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Representación de Fracciones y Punto Flotante',
            content: '''**Fracciones en Binario:**
• Se representan usando potencias negativas de 2.
• Ejemplo: 0.101₂ = 1×(1/2) + 0×(1/4) + 1×(1/8) = 0.625
• Algunas fracciones (como 1/3) no pueden representarse exactamente.

**Punto Flotante (IEEE 754):**
• Forma: ±mantisa × base^exponente
• En binario normalizado: 1.mantisa × 2^exponente
• Ejemplo: 6.25₁₀ = 110.01₂ = 1.1001 × 2²
• Se usan bits para signo, exponente y mantisa.

**Errores de Redondeo:**
• No todos los decimales pueden representarse exactamente.
• Importante en cálculos científicos y gráficos.

**Ejercicio Dinámico:**
Convierte 0.375 a binario y representa 10.75 en punto flotante normalizado.
''',
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildQuizSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Evaluación de Sistemas Numéricos',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 24),
          ..._quiz.asMap().entries.map((entry) {
            final index = entry.key;
            final question = entry.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF333333)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pregunta ${index + 1}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    question.question,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...question.options.asMap().entries.map((optionEntry) {
                    final optionIndex = optionEntry.key;
                    final option = optionEntry.value;
                    final isSelected = _answers[index] == optionIndex;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _answers[index] = optionIndex;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? accent.withOpacity(0.3)
                                : const Color(0xFF2A2A2A),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color:
                                  isSelected ? accent : const Color(0xFF444444),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color:
                                      isSelected ? accent : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected
                                        ? accent
                                        : const Color(0xFF666666),
                                    width: 2,
                                  ),
                                ),
                                child: isSelected
                                    ? const Icon(
                                        Icons.check,
                                        size: 12,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  option,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            );
          }),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildResultSection() {
    final passed = _score >= _threshold;
    final correctAnswers = (_score * _quiz.length).round();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: passed ? const Color(0xFF1B5E20) : const Color(0xFF5D4037),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color:
                    passed ? const Color(0xFF4CAF50) : const Color(0xFF8D6E63),
                width: 2,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  passed ? Icons.check_circle : Icons.cancel,
                  size: 64,
                  color: passed
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFF8D6E63),
                ),
                const SizedBox(height: 16),
                Text(
                  passed ? '¡Excelente trabajo!' : 'Sigue practicando',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Puntuación: $correctAnswers/${_quiz.length} (${(_score * 100).round()}%)',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  passed
                      ? 'Has demostrado un sólido entendimiento de sistemas numéricos'
                      : 'Revisa los conceptos teóricos y vuelve a intentarlo',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white60,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Revisión Detallada',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 16),
          ..._quiz.asMap().entries.map((entry) {
            final index = entry.key;
            final question = entry.value;
            final userAnswer = _answers[index];
            final isCorrect = userAnswer == question.correctIndex;
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isCorrect
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFF8D6E63),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isCorrect ? Icons.check_circle : Icons.cancel,
                        color: isCorrect
                            ? const Color(0xFF4CAF50)
                            : const Color(0xFF8D6E63),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Pregunta ${index + 1}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isCorrect
                              ? const Color(0xFF4CAF50)
                              : const Color(0xFF8D6E63),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    question.question,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (userAnswer != null)
                    Text(
                      'Tu respuesta: ${question.options[userAnswer]}',
                      style: TextStyle(
                        color: isCorrect
                            ? const Color(0xFF4CAF50)
                            : const Color(0xFF8D6E63),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  Text(
                    'Respuesta correcta: ${question.options[question.correctIndex]}',
                    style: const TextStyle(
                      color: Color(0xFF4CAF50),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Explicación: ${question.explanation}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 32),
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: accent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Continuar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    final stepNames = ['Ir a Examen', 'Ver Resultados'];
    return Container(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: SizedBox(
          width: 200,
          child: ElevatedButton(
            onPressed: _nextStep,
            style: ElevatedButton.styleFrom(
              backgroundColor: accent,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
            ),
            child: Text(
              stepNames[_step],
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required String content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF333333)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
              height: 1.6,
            ),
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
  final String explanation;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}
