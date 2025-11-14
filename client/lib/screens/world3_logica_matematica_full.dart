import 'package:flutter/material.dart';

/// Submódulo 3.1.3 — Lógica Matemática
/// Proposiciones, conectores lógicos, tablas de verdad y cuantificadores
class World3LogicaMatematicaFullScreen extends StatefulWidget {
  const World3LogicaMatematicaFullScreen({super.key});

  @override
  State<World3LogicaMatematicaFullScreen> createState() =>
      _World3LogicaMatematicaFullScreenState();
}

class _World3LogicaMatematicaFullScreenState
    extends State<World3LogicaMatematicaFullScreen> {
  final Color accent = const Color(0xFFAB47BC);
  int _step = 0; // 0: teoría, 1: examen, 2: resultado
  late final List<_QuizQuestion> _quiz;
  late final List<int?> _answers;
  double _score = 0;
  final double _threshold = 0.75;

  @override
  void initState() {
    super.initState();

    // Quiz de lógica matemática expandido
    _quiz = [
      const _QuizQuestion(
          question:
              '¿Cuál es el valor de verdad de (p ∧ q) cuando p = verdadero y q = falso?',
          options: [
            'Verdadero',
            'Falso',
            'Indeterminado',
            'Depende del contexto'
          ],
          correctIndex: 1,
          explanation:
              'La conjunción (∧) es verdadera solo cuando ambas proposiciones son verdaderas. Como q es falso, (p ∧ q) es falso.'),
      const _QuizQuestion(
          question:
              'Aplicando las leyes de De Morgan, ¬(p ∨ q) es equivalente a:',
          options: ['¬p ∨ ¬q', '¬p ∧ ¬q', 'p ∧ q', '¬p → ¬q'],
          correctIndex: 1,
          explanation:
              'Por las leyes de De Morgan: ¬(p ∨ q) ≡ (¬p ∧ ¬q). La negación de una disyunción es la conjunción de las negaciones.'),
      const _QuizQuestion(
          question: '¿Cuándo es falsa una implicación p → q?',
          options: [
            'Cuando p es falso',
            'Cuando q es falso',
            'Cuando p es verdadero y q es falso',
            'Nunca es falsa'
          ],
          correctIndex: 2,
          explanation:
              'Una implicación p → q es falsa únicamente cuando el antecedente p es verdadero y el consecuente q es falso.'),
      const _QuizQuestion(
          question: '¿Cuál es la negación de ∀x P(x)?',
          options: ['∀x ¬P(x)', '∃x ¬P(x)', '¬∃x P(x)', '∃x P(x)'],
          correctIndex: 1,
          explanation:
              'La negación del cuantificador universal es el cuantificador existencial de la negación: ¬∀x P(x) ≡ ∃x ¬P(x).'),
      const _QuizQuestion(
          question:
              'En la tabla de verdad de p ↔ q (bicondicional), ¿cuándo es verdadera?',
          options: [
            'Solo cuando p y q son verdaderos',
            'Cuando p y q tienen el mismo valor de verdad',
            'Solo cuando p y q son falsos',
            'Cuando p es verdadero o q es falso'
          ],
          correctIndex: 1,
          explanation:
              'El bicondicional p ↔ q es verdadero cuando ambas proposiciones tienen el mismo valor de verdad (ambas verdaderas o ambas falsas).'),
      const _QuizQuestion(
          question: '¿Cuál de las siguientes es una tautología?',
          options: ['p ∧ ¬p', 'p ∨ ¬p', 'p → ¬p', 'p ↔ ¬p'],
          correctIndex: 1,
          explanation:
              'p ∨ ¬p es una tautología porque siempre es verdadera independientemente del valor de p (ley del tercero excluido).'),
      const _QuizQuestion(
          question: 'Si ∃x P(x) es verdadero, esto significa que:',
          options: [
            'Todos los elementos satisfacen P(x)',
            'Ningún elemento satisface P(x)',
            'Al menos un elemento satisface P(x)',
            'Exactamente un elemento satisface P(x)'
          ],
          correctIndex: 2,
          explanation:
              'El cuantificador existencial ∃x P(x) significa que existe al menos un elemento en el dominio que satisface la propiedad P(x).'),
      const _QuizQuestion(
          question: '¿Cuál es el contrarecíproco de p → q?',
          options: ['q → p', '¬p → ¬q', '¬q → ¬p', 'p → ¬q'],
          correctIndex: 2,
          explanation:
              'El contrarecíproco de p → q es ¬q → ¬p, y es lógicamente equivalente a la implicación original.'),
      const _QuizQuestion(
          question:
              'En algoritmos, ¿qué valida la expresión ∀i (0 ≤ i < n) → (array[i] ≥ 0)?',
          options: [
            'El array está ordenado',
            'Todos los elementos del array son no negativos',
            'El array tiene exactamente n elementos',
            'El array no está vacío'
          ],
          correctIndex: 1,
          explanation:
              'Esta expresión valida que para todo índice válido i en el array, el elemento array[i] es mayor o igual a cero (no negativo).'),
      const _QuizQuestion(
          question: 'La expresión ¬(∀x P(x)) es equivalente a:',
          options: ['∀x ¬P(x)', '∃x ¬P(x)', '¬∃x P(x)', '∃x P(x)'],
          correctIndex: 1,
          explanation:
              'Por las leyes de De Morgan para cuantificadores: ¬(∀x P(x)) ≡ ∃x ¬P(x). No todos satisfacen P equivale a existe al menos uno que no satisface P.'),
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
        title: const Text('Lógica Matemática'),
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
            title: 'Proposiciones y Conectores Lógicos',
            content:
                '''La lógica matemática es el fundamento para el razonamiento formal en ciencias de la computación y matemáticas.

**Proposiciones:**
Una proposición es una declaración que puede ser verdadera o falsa, pero no ambas.

**Ejemplos de proposiciones:**
• "El número 7 es primo" (verdadero)
• "2 + 2 = 5" (falso)
• "Si x > 0, entonces x² > 0" (verdadero para x ≠ 0)

**No son proposiciones:**
• "¿Qué hora es?" (pregunta)
• "Estudia matemáticas" (comando)
• "x + 1 = 5" (depende del valor de x)

**Conectores Lógicos Fundamentales:**

**Negación (¬):**
• ¬p: "no p" o "es falso que p"
• Si p es verdadero, entonces ¬p es falso
• Si p es falso, entonces ¬p es verdadero

**Conjunción (∧):**
• p ∧ q: "p y q"
• Verdadero solo cuando ambas proposiciones son verdaderas
• Tabla de verdad:
  p | q | p ∧ q
  V | V |   V
  V | F |   F
  F | V |   F
  F | F |   F

**Disyunción (∨):**
• p ∨ q: "p o q" (o inclusivo)
• Falso solo cuando ambas proposiciones son falsas
• Tabla de verdad:
  p | q | p ∨ q
  V | V |   V
  V | F |   V
  F | V |   V
  F | F |   F

**Disyunción Exclusiva (⊕):**
• p ⊕ q: "p o q, pero no ambos"
• Verdadero cuando las proposiciones tienen valores diferentes''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Implicaciones y Equivalencias',
            content:
                '''Las implicaciones y equivalencias son fundamentales para el razonamiento lógico y la demostración de teoremas.

**Implicación (→):**
• p → q: "si p, entonces q"
• p es el antecedente, q es el consecuente
• Falso solo cuando p es verdadero y q es falso

**Tabla de verdad de la implicación:**
  p | q | p → q
  V | V |   V
  V | F |   F
  F | V |   V
  F | F |   V

**Interpretación:** Una implicación es una promesa que solo se rompe cuando el antecedente es verdadero y el consecuente es falso.

**Variantes de la Implicación:**
• **Conversa:** q → p
• **Inversa:** ¬p → ¬q
• **Contrarecíproco:** ¬q → ¬p (equivalente a la original)

**Bicondicional (↔):**
• p ↔ q: "p si y solo si q"
• Equivalente a (p → q) ∧ (q → p)
• Verdadero cuando ambas proposiciones tienen el mismo valor de verdad

**Equivalencia Lógica (≡):**
Dos proposiciones son lógicamente equivalentes si tienen los mismos valores de verdad en todas las interpretaciones posibles.

**Equivalencias Importantes:**
• Ley de doble negación: ¬¬p ≡ p
• Leyes conmutativas: p ∧ q ≡ q ∧ p, p ∨ q ≡ q ∨ p
• Leyes asociativas: (p ∧ q) ∧ r ≡ p ∧ (q ∧ r)
• Leyes distributivas: p ∧ (q ∨ r) ≡ (p ∧ q) ∨ (p ∧ r)
• Leyes de absorción: p ∧ (p ∨ q) ≡ p, p ∨ (p ∧ q) ≡ p
• Leyes de identidad: p ∧ V ≡ p, p ∨ F ≡ p
• Leyes de dominación: p ∧ F ≡ F, p ∨ V ≡ V''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Leyes de De Morgan',
            content:
                '''Las leyes de De Morgan son fundamentales para la simplificación de expresiones lógicas y el diseño de circuitos.

**Leyes de De Morgan:**

**Primera Ley:**
¬(p ∧ q) ≡ (¬p ∨ ¬q)
"La negación de una conjunción es la disyunción de las negaciones"

**Segunda Ley:**
¬(p ∨ q) ≡ (¬p ∧ ¬q)
"La negación de una disyunción es la conjunción de las negaciones"

**Verificación por Tabla de Verdad:**
  p | q | p∧q | ¬(p∧q) | ¬p | ¬q | ¬p∨¬q
  V | V |  V  |   F    | F  | F |   F
  V | F |  F  |   V    | F  | V |   V
  F | V |  F  |   V    | V  | F |   V
  F | F |  F  |   V    | V  | V |   V

**Generalización:**
Las leyes de De Morgan se extienden a múltiples variables:
• ¬(p₁ ∧ p₂ ∧ ... ∧ pₙ) ≡ (¬p₁ ∨ ¬p₂ ∨ ... ∨ ¬pₙ)
• ¬(p₁ ∨ p₂ ∨ ... ∨ pₙ) ≡ (¬p₁ ∧ ¬p₂ ∧ ... ∧ ¬pₙ)

**Aplicaciones en Programación:**
• Simplificación de condiciones complejas
• Optimización de expresiones booleanas
• Diseño de circuitos lógicos
• Análisis de algoritmos condicionales

**Ejemplo Práctico:**
Si queremos negar la condición "(edad >= 18) AND (tienePermiso)"
Aplicando De Morgan: "NOT (edad >= 18) OR NOT (tienePermiso)"
Que se traduce a: "(edad < 18) OR (NOT tienePermiso)"

**Relación con Teoría de Conjuntos:**
Las leyes de De Morgan también aplican a operaciones con conjuntos:
• (A ∪ B)' = A' ∩ B'
• (A ∩ B)' = A' ∪ B' ''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Tablas de Verdad',
            content:
                '''Las tablas de verdad son herramientas sistemáticas para evaluar expresiones lógicas complejas.

**Construcción de Tablas de Verdad:**

**Paso 1:** Identificar todas las proposiciones simples
**Paso 2:** Determinar el número de filas (2ⁿ donde n = número de proposiciones)
**Paso 3:** Listar todas las combinaciones posibles de valores de verdad
**Paso 4:** Evaluar la expresión para cada combinación

**Ejemplo: (p ∧ q) → (p ∨ r)**
  p | q | r | p∧q | p∨r | (p∧q)→(p∨r)
  V | V | V |  V  |  V  |     V
  V | V | F |  V  |  V  |     V
  V | F | V |  F  |  V  |     V
  V | F | F |  F  |  V  |     V
  F | V | V |  F  |  F  |     V
  F | V | F |  F  |  F  |     V
  F | F | V |  F  |  F  |     V
  F | F | F |  F  |  F  |     V

**Tipos de Fórmulas Lógicas:**

**Tautología:** Siempre verdadera
• Ejemplo: p ∨ ¬p (ley del tercero excluido)
• En programación: condiciones que siempre se cumplen

**Contradicción:** Siempre falsa
• Ejemplo: p ∧ ¬p
• En programación: condiciones imposibles que indican errores

**Contingencia:** Puede ser verdadera o falsa
• Ejemplo: p ∧ q
• En programación: condiciones que dependen del estado

**Aplicaciones Computacionales:**
• Verificación de equivalencia de circuitos
• Análisis de condiciones en programas
• Optimización de expresiones booleanas
• Diseño de sistemas de control
• Validación de especificaciones de software

**Simplificación usando Tablas de Verdad:**
Las tablas de verdad permiten identificar:
• Expresiones equivalentes más simples
• Condiciones redundantes
• Optimizaciones posibles en código''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Cuantificadores',
            content:
                '''Los cuantificadores extienden la lógica proposicional para manejar propiedades sobre dominios de elementos.

**Cuantificador Universal (∀):**
∀x P(x): "Para todo x, P(x) es verdadero"
• Se lee: "para todo x" o "para cada x"
• Es verdadero si P(x) es verdadero para todos los elementos del dominio
• Es falso si existe al menos un elemento para el cual P(x) es falso

**Ejemplos:**
• ∀x ∈ ℕ (x ≥ 0): "Todo número natural es no negativo" (verdadero)
• ∀x ∈ ℝ (x² ≥ 0): "El cuadrado de todo número real es no negativo" (verdadero)
• ∀n ∈ ℕ (n es par): "Todo número natural es par" (falso)

**Cuantificador Existencial (∃):**
∃x P(x): "Existe x tal que P(x) es verdadero"
• Se lee: "existe x tal que" o "para algún x"
• Es verdadero si P(x) es verdadero para al menos un elemento del dominio
• Es falso si P(x) es falso para todos los elementos del dominio

**Ejemplos:**
• ∃x ∈ ℕ (x es primo): "Existe un número natural que es primo" (verdadero)
• ∃x ∈ ℝ (x² = -1): "Existe un número real cuyo cuadrado es -1" (falso)
• ∃n ∈ ℕ (n > 1000): "Existe un número natural mayor que 1000" (verdadero)

**Cuantificador Existencial Único (∃!):**
∃!x P(x): "Existe exactamente un x tal que P(x)"
• Combina existencia con unicidad
• Equivale a: ∃x P(x) ∧ ∀y (P(y) → y = x)

**Negación de Cuantificadores:**
• ¬∀x P(x) ≡ ∃x ¬P(x)
• ¬∃x P(x) ≡ ∀x ¬P(x)

**Cuantificadores Múltiples:**
• ∀x ∀y P(x,y): Para todo x y todo y, P(x,y)
• ∃x ∃y P(x,y): Existe x y existe y tal que P(x,y)
• ∀x ∃y P(x,y): Para todo x, existe y tal que P(x,y)
• ∃x ∀y P(x,y): Existe x tal que para todo y, P(x,y)

**Orden de Cuantificadores:**
El orden importa: ∀x ∃y P(x,y) ≠ ∃y ∀x P(x,y)
• ∀x ∃y (y > x): "Para cada número, existe otro mayor"
• ∃y ∀x (y > x): "Existe un número mayor que todos los demás"''',
          ),
          const SizedBox(height: 16),
          _sectionCard(
            title: 'Aplicación en Validación de Algoritmos',
            content:
                '''La lógica matemática es esencial para la verificación formal y validación de algoritmos y programas.

**Especificaciones Formales:**
Los algoritmos se especifican usando lógica de predicados para definir:
• **Precondiciones:** Condiciones que deben ser verdaderas antes de ejecutar
• **Postcondiciones:** Condiciones garantizadas después de la ejecución
• **Invariantes:** Propiedades que se mantienen durante la ejecución

**Ejemplo - Algoritmo de Búsqueda:**
```
Precondición: ∀i (0 ≤ i < array.length → array[i] está definido)
Postcondición: (resultado = -1 ∧ ∀i (0 ≤ i < array.length → array[i] ≠ target)) ∨
               (0 ≤ resultado < array.length ∧ array[resultado] = target)
```

**Invariantes de Bucle:**
Propiedades que permanecen verdaderas en cada iteración.

**Ejemplo - Suma de Array:**
```
for (int i = 0; i < array.length; i++) {
    sum += array[i];
}
```
**Invariante:** suma = ∑(array[j] para j de 0 a i-1)

**Verificación de Correctitud:**
• **Corrección Parcial:** Si el algoritmo termina, produce el resultado correcto
• **Corrección Total:** El algoritmo siempre termina y produce el resultado correcto

**Lógica Temporal:**
Extiende la lógica clásica para expresar propiedades sobre el tiempo:
• **G(φ):** "Globalmente φ" - φ siempre es verdadero
• **F(φ):** "Finalmente φ" - φ eventualmente será verdadero
• **X(φ):** "Siguiente φ" - φ es verdadero en el siguiente estado

**Verificación de Propiedades de Seguridad:**
• Deadlock freedom: G(¬deadlock)
• Mutual exclusion: G(¬(proceso1_en_CS ∧ proceso2_en_CS))
• Ausencia de desbordamiento: G(0 ≤ índice < tamaño_array)

**Herramientas de Verificación:**
• **Model Checkers:** SPIN, TLA+, CBMC
• **Theorem Provers:** Coq, Isabelle/HOL, Lean
• **Análisis Estático:** verificación automática de propiedades

**Aplicaciones Prácticas:**
• Sistemas críticos (aviación, medicina, finanzas)
• Protocolos de comunicación
• Sistemas operativos y drivers
• Algoritmos criptográficos
• Sistemas distribuidos y concurrentes

**Ejemplo de Validación - Algoritmo de Ordenamiento:**
```
Precondición: array tiene n elementos
Postcondición: ∀i (0 ≤ i < n-1 → array[i] ≤ array[i+1]) ∧
               array es permutación del array original
```''',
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
            'Evaluación de Lógica Matemática',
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
                      ? 'Has demostrado un sólido entendimiento de lógica matemática'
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
