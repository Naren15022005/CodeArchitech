import 'package:flutter/material.dart';

/// Submódulo 3.1.2 — Matemática Discreta
/// Conjuntos, relaciones, funciones y estructuras discretas fundamentales
class World3SubmoduleMatematicaDiscretaScreen extends StatefulWidget {
  const World3SubmoduleMatematicaDiscretaScreen({super.key});

  @override
  State<World3SubmoduleMatematicaDiscretaScreen> createState() =>
      _World3SubmoduleMatematicaDiscretaScreenState();
}

class _World3SubmoduleMatematicaDiscretaScreenState
    extends State<World3SubmoduleMatematicaDiscretaScreen> {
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

    // Ejercicios de código para matemática discreta
    _codeExercises = [
      const _CodeExercise(
          title: 'Operaciones con Conjuntos',
          description:
              'Implementa funciones para unión, intersección y diferencia de conjuntos',
          template:
              'def union(A, B):\n    return\n\ndef interseccion(A, B):\n    return\n\ndef diferencia(A, B):\n    return',
          expectedAnswer: 'set(A) | set(B), set(A) & set(B), set(A) - set(B)',
          hint: 'Usa los operadores |, & y - para conjuntos en Python'),
      const _CodeExercise(
          title: 'Verificar Relación',
          description:
              'Determina si una relación R es reflexiva, simétrica o transitiva',
          template:
              'def es_reflexiva(R, A):\n    # R es conjunto de tuplas (a,b)\n    # A es el conjunto dominio\n    return\n\ndef es_simetrica(R):\n    return',
          expectedAnswer:
              'all((a,a) in R for a in A), all((b,a) in R for (a,b) in R)',
          hint: 'Reflexiva: ∀a∈A, (a,a)∈R. Simétrica: ∀(a,b)∈R, (b,a)∈R'),
      const _CodeExercise(
          title: 'Función Inyectiva y Sobreyectiva',
          description:
              'Verifica si una función (representada como diccionario) es inyectiva o sobreyectiva',
          template:
              'def es_inyectiva(f):\n    # f es un diccionario {dominio: codominio}\n    return\n\ndef es_sobreyectiva(f, codominio):\n    return',
          expectedAnswer:
              'len(set(f.values())) == len(f), set(f.values()) == set(codominio)',
          hint:
              'Inyectiva: valores únicos. Sobreyectiva: todos los elementos del codominio están en la imagen'),
    ];

    _codeAnswers = List.filled(_codeExercises.length, '');

    // Quiz de matemática discreta
    _quiz = [
      const _QuizQuestion(
          question: '¿Cuál es el resultado de {1,2,3} ∪ {3,4,5}?',
          options: ['{1,2,3,4,5}', '{3}', '{1,2,4,5}', '{1,2,3,3,4,5}'],
          correctIndex: 0,
          explanation:
              'La unión incluye todos los elementos de ambos conjuntos, sin duplicados'),
      const _QuizQuestion(
          question: '¿Cuál es el resultado de {1,2,3} ∩ {2,3,4}?',
          options: ['{1,4}', '{2,3}', '{1,2,3,4}', '∅'],
          correctIndex: 1,
          explanation:
              'La intersección contiene solo los elementos comunes a ambos conjuntos'),
      const _QuizQuestion(
          question: '¿Cuántos subconjuntos tiene un conjunto con 3 elementos?',
          options: ['6', '8', '9', '3'],
          correctIndex: 1,
          explanation:
              'Un conjunto con n elementos tiene 2ⁿ subconjuntos. 2³ = 8'),
      const _QuizQuestion(
          question: 'Una relación R es reflexiva si:',
          options: [
            '∀a∈A, (a,a)∈R',
            '∀(a,b)∈R, (b,a)∈R',
            '∀a,b,c∈A, si (a,b)∈R y (b,c)∈R entonces (a,c)∈R',
            'Ninguna es correcta'
          ],
          correctIndex: 0,
          explanation:
              'Una relación es reflexiva si todo elemento se relaciona consigo mismo'),
      const _QuizQuestion(
          question: 'Una función f: A → B es inyectiva si:',
          options: [
            'Todo elemento de B tiene preimagen',
            'Elementos distintos tienen imágenes distintas',
            'Es tanto inyectiva como sobreyectiva',
            'f(a) = a para todo a'
          ],
          correctIndex: 1,
          explanation:
              'Una función es inyectiva si elementos diferentes del dominio tienen imágenes diferentes'),
      const _QuizQuestion(
          question: '¿Cuál es el producto cartesiano {1,2} × {a,b}?',
          options: [
            '{1,2,a,b}',
            '{(1,a), (1,b), (2,a), (2,b)}',
            '{(1,2), (a,b)}',
            '{1a, 1b, 2a, 2b}'
          ],
          correctIndex: 1,
          explanation:
              'El producto cartesiano es el conjunto de todos los pares ordenados posibles'),
      const _QuizQuestion(
          question: 'La cardinalidad de {∅, {∅}} es:',
          options: ['0', '1', '2', '3'],
          correctIndex: 2,
          explanation:
              'El conjunto tiene dos elementos: el conjunto vacío y el conjunto que contiene al conjunto vacío'),
      const _QuizQuestion(
          question: '¿Cuál de estas es una relación de equivalencia?',
          options: [
            'Menor que (<)',
            'Es divisor de',
            'Congruencia módulo n',
            'Menor o igual que (≤)'
          ],
          correctIndex: 2,
          explanation:
              'La congruencia módulo n es reflexiva, simétrica y transitiva'),
      const _QuizQuestion(
          question: 'Si |A| = 4 y |B| = 3, entonces |A × B| =',
          options: ['7', '12', '64', '81'],
          correctIndex: 1,
          explanation:
              'La cardinalidad del producto cartesiano es |A| × |B| = 4 × 3 = 12'),
      const _QuizQuestion(
          question: 'El conjunto potencia de {1,2} es:',
          options: [
            '{1,2}',
            '{∅, {1}, {2}}',
            '{∅, {1}, {2}, {1,2}}',
            '{{1}, {2}}'
          ],
          correctIndex: 2,
          explanation:
              'El conjunto potencia incluye todos los subconjuntos: ∅, {1}, {2}, {1,2}'),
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
        title: const Text('Matemática Discreta'),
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
          _sectionCard(
            title: 'Introducción a la Matemática Discreta',
            content:
                'La matemática discreta estudia estructuras matemáticas que son fundamentalmente discretas (contables) en lugar de continuas. Es esencial en ciencias de la computación, criptografía y algoritmos.',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Teoría de Conjuntos',
            content:
                '''**Conjunto**: Colección bien definida de objetos distintos

**Operaciones básicas:**
• **Unión (A ∪ B)**: Elementos que están en A o en B (o en ambos)
• **Intersección (A ∩ B)**: Elementos que están en A y en B
• **Diferencia (A - B)**: Elementos en A pero no en B
• **Complemento (Aᶜ)**: Elementos del universo que no están en A

**Propiedades importantes:**
• Conmutativa: A ∪ B = B ∪ A
• Asociativa: (A ∪ B) ∪ C = A ∪ (B ∪ C)
• Distributiva: A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C)

**Leyes de De Morgan:**
• (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ
• (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Relaciones',
            content: '''**Relación**: Subconjunto del producto cartesiano A × B

**Propiedades de relaciones en A × A:**

• **Reflexiva**: ∀a ∈ A, (a,a) ∈ R
  Ejemplo: "es igual a", "es menor o igual que"

• **Simétrica**: ∀a,b ∈ A, si (a,b) ∈ R entonces (b,a) ∈ R
  Ejemplo: "es hermano de", "es igual a"

• **Transitiva**: ∀a,b,c ∈ A, si (a,b) ∈ R y (b,c) ∈ R entonces (a,c) ∈ R
  Ejemplo: "es menor que", "es ancestro de"

**Relación de equivalencia**: Reflexiva, simétrica y transitiva
**Orden parcial**: Reflexiva, antisimétrica y transitiva''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Funciones',
            content:
                '''**Función f: A → B**: Relación donde cada elemento de A se relaciona con exactamente un elemento de B

**Tipos de funciones:**

• **Inyectiva (uno a uno)**: 
  ∀a₁,a₂ ∈ A, si f(a₁) = f(a₂) entonces a₁ = a₂
  Elementos diferentes tienen imágenes diferentes

• **Sobreyectiva (sobre)**: 
  ∀b ∈ B, ∃a ∈ A tal que f(a) = b
  Todos los elementos del codominio están en la imagen

• **Biyectiva**: Inyectiva y sobreyectiva
  Establece correspondencia uno a uno entre A y B

**Composición**: (g ∘ f)(x) = g(f(x))
**Función inversa**: f⁻¹ existe si y solo si f es biyectiva''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Cardinalidad y Conteo',
            content: '''**Cardinalidad**: Número de elementos en un conjunto

**Principios de conteo:**
• **Principio de adición**: |A ∪ B| = |A| + |B| - |A ∩ B|
• **Principio de multiplicación**: |A × B| = |A| × |B|
• **Conjunto potencia**: |P(A)| = 2^|A|

**Combinatoria básica:**
• **Permutaciones**: P(n,r) = n!/(n-r)!
• **Combinaciones**: C(n,r) = n!/(r!(n-r)!)

**Principio del palomar**: Si n objetos se colocan en m cajas y n > m, entonces al menos una caja contiene más de un objeto''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Aplicaciones en Programación',
            content: '''La matemática discreta es fundamental en:

• **Estructuras de datos**: Conjuntos, relaciones entre elementos
• **Bases de datos**: Relaciones, consultas, normalización
• **Algoritmos de grafos**: Representación de redes, caminos
• **Criptografía**: Teoría de números, funciones hash
• **Análisis de algoritmos**: Combinatoria, complejidad
• **Lógica computacional**: Sistemas formales, verificación''',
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
            final index = entry.key;
            final exercise = entry.value;
            return _buildCodeExercise(index, exercise);
          }),
        ],
      ),
    );
  }

  Widget _buildCodeExercise(int index, _CodeExercise exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
            exercise.title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            exercise.description,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1117),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.withOpacity(0.3)),
            ),
            child: Text(
              exercise.template,
              style: const TextStyle(
                fontFamily: 'monospace',
                color: Colors.green,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            maxLines: 3,
            style:
                const TextStyle(color: Colors.white, fontFamily: 'monospace'),
            decoration: InputDecoration(
              hintText: 'Escribe tu solución aquí...',
              hintStyle: const TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: accent.withOpacity(0.5)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: accent),
              ),
            ),
            onChanged: (value) => _codeAnswers[index] = value,
          ),
          const SizedBox(height: 8),
          Text(
            'Pista: ${exercise.hint}',
            style: TextStyle(
              color: accent.withOpacity(0.7),
              fontSize: 12,
              fontStyle: FontStyle.italic,
            ),
          ),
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
            'Evaluación Final',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Responde correctamente al menos ${(_threshold * 100).toInt()}% para aprobar',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 20),
          ..._quiz.asMap().entries.map((entry) {
            final index = entry.key;
            final question = entry.value;
            return _buildQuestionCard(index, question);
          }),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(int index, _QuizQuestion question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
            'Pregunta ${index + 1}',
            style: TextStyle(
              color: accent,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            question.question,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 12),
          ...question.options.asMap().entries.map((entry) {
            final optionIndex = entry.key;
            final option = entry.value;
            final isSelected = _answers[index] == optionIndex;

            return GestureDetector(
              onTap: () => setState(() => _answers[index] = optionIndex),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color:
                      isSelected ? accent.withOpacity(0.2) : Colors.transparent,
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
                              color: Colors.white, size: 14)
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        option,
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
    final success = _score >= _threshold;
    final percentage = (_score * 100).toInt();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            success ? Icons.check_circle : Icons.cancel,
            size: 80,
            color: success ? Colors.green : Colors.red,
          ),
          const SizedBox(height: 16),
          Text(
            success ? '¡Felicitaciones!' : 'Necesitas más práctica',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: success ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Puntuación: $percentage%',
            style: const TextStyle(fontSize: 18, color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Text(
            success
                ? 'Has dominado los conceptos fundamentales de matemática discreta'
                : 'Revisa la teoría y practica más los ejercicios',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 24),
          if (!success)
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _step = 0;
                  _answers.fillRange(0, _answers.length, null);
                  _codeAnswers.fillRange(0, _codeAnswers.length, '');
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: accent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: const Text('Intentar de nuevo'),
            ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    final canProceed = () {
      switch (_step) {
        case 0:
          return true; // Teoría siempre puede avanzar
        case 1:
          return _codeAnswers.every((answer) => answer.trim().isNotEmpty);
        case 2:
          return _answers.every((answer) => answer != null);
        default:
          return false;
      }
    }();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: canProceed ? _nextStep : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            _step == 2 ? 'Finalizar Quiz' : 'Siguiente',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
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
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// Clases auxiliares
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
