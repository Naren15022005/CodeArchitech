import 'package:flutter/material.dart';

/// Submódulo 3.1.1 — Aritmética (Versión Completa con Nuevo Nombre)
/// Operaciones básicas, propiedades y algoritmos fundamentales
class World3AritmeticaFullScreen extends StatefulWidget {
  const World3AritmeticaFullScreen({super.key});

  @override
  State<World3AritmeticaFullScreen> createState() =>
      _World3AritmeticaFullScreenState();
}

class _World3AritmeticaFullScreenState
    extends State<World3AritmeticaFullScreen> {
  final Color accent = const Color(0xFFAB47BC);
  int _step = 0; // 0: teoría, 1: examen, 2: resultado
  late final List<_QuizQuestion> _quiz;
  late final List<int?> _answers;
  double _score = 0;
  final double _threshold = 0.75;

  @override
  void initState() {
    super.initState();

    // Quiz de aritmética expandido basado en toda la teoría
    _quiz = [
      const _QuizQuestion(
          question:
              'Según la jerarquía de operaciones, ¿cuál es el resultado de 2 + 3 × 4²?',
          options: ['100', '50', '20', '398'],
          correctIndex: 1,
          explanation:
              'Primero exponentes: 4² = 16, luego multiplicación: 3 × 16 = 48, finalmente suma: 2 + 48 = 50'),
      const _QuizQuestion(
          question: 'Usando las leyes de exponentes, simplifica: a³ × a⁵ ÷ a²',
          options: ['a⁶', 'a¹⁰', 'a³⁰', 'a¹'],
          correctIndex: 0,
          explanation:
              'a³ × a⁵ = a⁸ (suma exponentes), luego a⁸ ÷ a² = a⁶ (resta exponentes)'),
      const _QuizQuestion(
          question:
              '¿Cuál es el MCD de 48 y 18 usando el algoritmo de Euclides?',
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
          question: 'Aplica la propiedad distributiva: 5(x + 3)',
          options: ['5x + 3', '5x + 15', 'x + 15', '5x + 8'],
          correctIndex: 1,
          explanation:
              'Por propiedad distributiva: 5(x + 3) = 5×x + 5×3 = 5x + 15'),
      const _QuizQuestion(
          question: 'Simplifica: (x + 2)² usando productos notables',
          options: ['x² + 4', 'x² + 2x + 4', 'x² + 4x + 4', 'x² + 4x + 2'],
          correctIndex: 2,
          explanation:
              'Producto notable: (a + b)² = a² + 2ab + b². Entonces (x + 2)² = x² + 2(x)(2) + 2² = x² + 4x + 4'),
      const _QuizQuestion(
          question: 'En la división 127 ÷ 15, ¿cuál es el resto?',
          options: ['2', '7', '8', '12'],
          correctIndex: 1,
          explanation:
              '127 = 15×8 + 7, por lo tanto el resto es 7. Verificación: 15×8 = 120, 127-120 = 7'),
      const _QuizQuestion(
          question: '¿Cuál es el valor de 2⁻³?',
          options: ['1/8', '1/6', '-8', '-6'],
          correctIndex: 0,
          explanation: 'Por definición: a⁻ⁿ = 1/aⁿ. Entonces 2⁻³ = 1/2³ = 1/8'),
      const _QuizQuestion(
          question: 'Factoriza completamente: 60',
          options: ['2² × 3 × 5', '4 × 15', '2³ × 5', '3² × 2 × 5'],
          correctIndex: 0,
          explanation:
              '60 = 4 × 15 = 4 × 3 × 5 = 2² × 3 × 5 (factorización en primos)'),
      const _QuizQuestion(
          question: 'Calcula: ³√27 × √16',
          options: ['6', '12', '24', '48'],
          correctIndex: 1,
          explanation:
              '³√27 = 3 (porque 3³ = 27), √16 = 4 (porque 4² = 16). Entonces 3 × 4 = 12'),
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
        title: const Text('Aritmética'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(child: _buildCurrentStep()),
          if (_step < 2) _buildNextButton(),
        ],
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
            title: 'Operaciones Básicas',
            content:
                '''Las operaciones aritméticas fundamentales son la base de toda matemática computacional.

**Suma (Adición):**
• a + b = c donde c es la suma
• Propiedades: conmutativa (a+b = b+a), asociativa ((a+b)+c = a+(b+c))
• Elemento neutro: a + 0 = a

**Resta (Sustracción):**
• a - b = c donde c es la diferencia
• No es conmutativa: a - b ≠ b - a (en general)
• a - b = a + (-b)

**Multiplicación:**
• a × b = c donde c es el producto
• Propiedades: conmutativa (a×b = b×a), asociativa, distributiva
• Elemento neutro: a × 1 = a
• Elemento absorbente: a × 0 = 0

**División:**
• a ÷ b = c resto r, donde a = b×c + r y 0 ≤ r < b
• División exacta cuando r = 0
• No es conmutativa ni asociativa

**Operación Módulo:**
• a mod b = r (resto de a ÷ b)
• Fundamental en aritmética modular y algoritmos''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Jerarquía de Operaciones',
            content: '''El orden correcto para evaluar expresiones matemáticas.

**Regla PEMDAS/BODMAS:**
1. **Paréntesis/Brackets** - ( )
2. **Exponentes/Orders** - aⁿ, √a
3. **Multiplicación y División** - de izquierda a derecha
4. **Suma y Resta** - de izquierda a derecha

**Ejemplos:**
• 2 + 3 × 4 = 2 + 12 = 14 (no 20)
• (2 + 3) × 4 = 5 × 4 = 20
• 2³ × 3 + 4 = 8 × 3 + 4 = 24 + 4 = 28
• 12 ÷ 3 × 2 = 4 × 2 = 8 (no 2)

**Aplicación en programación:**
• Los compiladores siguen estas reglas
• Los paréntesis modifican la precedencia
• Crucial para algoritmos matemáticos correctos''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Potencias y Raíces',
            content: '''Operaciones de exponenciación y radicación.

**Potencias (Exponenciación):**
• aⁿ = a × a × ... × a (n veces)
• Base: a, Exponente: n
• a⁰ = 1 (para a ≠ 0)
• a¹ = a
• a⁻ⁿ = 1/aⁿ

**Leyes de Exponentes:**
• aᵐ × aⁿ = aᵐ⁺ⁿ
• aᵐ ÷ aⁿ = aᵐ⁻ⁿ
• (aᵐ)ⁿ = aᵐˣⁿ
• (ab)ⁿ = aⁿbⁿ
• (a/b)ⁿ = aⁿ/bⁿ

**Raíces:**
• ⁿ√a = b significa bⁿ = a
• √a = a^(1/2) (raíz cuadrada)
• ³√a = a^(1/3) (raíz cúbica)
• ⁿ√(aᵐ) = a^(m/n)

**Propiedades de Raíces:**
• ⁿ√(ab) = ⁿ√a × ⁿ√b
• ⁿ√(a/b) = ⁿ√a / ⁿ√b
• ᵐ√(ⁿ√a) = ᵐⁿ√a''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Álgebra de Expresiones',
            content:
                '''Manipulación y simplificación de expresiones algebraicas.

**Términos y Factores:**
• Término: parte de una expresión separada por + o -
• Factor: elementos multiplicados en un término
• Coeficiente: factor numérico de un término

**Términos Semejantes:**
• Tienen las mismas variables con los mismos exponentes
• Se pueden sumar/restar: 3x² + 5x² = 8x²
• No semejantes: 3x² + 5x (diferentes exponentes)

**Operaciones con Expresiones:**
• Suma: (3x + 2) + (x - 1) = 4x + 1
• Resta: (3x + 2) - (x - 1) = 2x + 3
• Multiplicación: (x + 2)(x + 3) = x² + 5x + 6
• División: factorización y simplificación

**Productos Notables:**
• (a + b)² = a² + 2ab + b²
• (a - b)² = a² - 2ab + b²
• (a + b)(a - b) = a² - b²
• (a + b)³ = a³ + 3a²b + 3ab² + b³''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Factorización y MCD',
            content: '''Descomposición de números y expresiones en factores.

**Factorización de Números:**
• Todo número se puede expresar como producto de primos
• 12 = 2² × 3
• 60 = 2² × 3 × 5
• Factorización única (Teorema Fundamental de Aritmética)

**Máximo Común Divisor (MCD):**
• Mayor número que divide a dos o más números
• **Algoritmo de Euclides:**
  1. MCD(a,b) donde a > b
  2. Si b = 0, entonces MCD = a
  3. Si no, MCD(a,b) = MCD(b, a mod b)

**Ejemplo del Algoritmo:**
• MCD(48, 18):
• 48 = 18 × 2 + 12
• 18 = 12 × 1 + 6  
• 12 = 6 × 2 + 0
• MCD(48, 18) = 6

**Mínimo Común Múltiplo (MCM):**
• MCM(a,b) = (a × b) / MCD(a,b)
• Menor número divisible por ambos números
• MCM(48, 18) = (48 × 18) / 6 = 144''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Propiedades Clave y Aplicaciones',
            content: '''Propiedades fundamentales que sustentan la aritmética.

**Propiedades de Cierre:**
• Los números naturales son cerrados bajo suma y multiplicación
• Los enteros son cerrados bajo suma, resta y multiplicación
• Los racionales son cerrados bajo las cuatro operaciones básicas

**Propiedades de Identidad:**
• Suma: a + 0 = a (identidad aditiva)
• Multiplicación: a × 1 = a (identidad multiplicativa)

**Propiedades de Inverso:**
• Aditivo: a + (-a) = 0
• Multiplicativo: a × (1/a) = 1 (para a ≠ 0)

**Propiedad Distributiva:**
• a × (b + c) = a × b + a × c
• Fundamental para expandir expresiones
• Base de algoritmos de multiplicación eficientes

**Aplicaciones en Programación:**
• Optimización de cálculos
• Verificación de algoritmos
• Aritmética modular en criptografía
• Algoritmos de factorización para seguridad
• Generación de números pseudoaleatorios''',
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _sectionCard({required String title, required String content}) {
    return Container(
      width: double.infinity,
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
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.4,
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
              'Examen de Aritmética',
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
    final stepNames = ['Ir a Examen', 'Ver Resultados'];
    return Container(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: 200, // Tamaño moderado del botón
        child: ElevatedButton(
          onPressed: _nextStep,
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            padding:
                const EdgeInsets.symmetric(vertical: 12), // Padding reducido
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            stepNames[_step],
            style: const TextStyle(
              fontSize: 14, // Tamaño de fuente reducido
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
