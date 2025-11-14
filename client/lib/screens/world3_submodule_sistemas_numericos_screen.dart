import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../models/challenge.dart';

/// Submódulo 3.1.4 — Sistemas Numéricos (Avanzado)
/// Binario, octal, hexadecimal, conversiones y representación en computadores
class World3SubmoduleSistemasNumericosScreen extends StatefulWidget {
  const World3SubmoduleSistemasNumericosScreen({super.key});

  @override
  State<World3SubmoduleSistemasNumericosScreen> createState() =>
      _World3SubmoduleSistemasNumericosScreenState();
}

class _World3SubmoduleSistemasNumericosScreenState
    extends State<World3SubmoduleSistemasNumericosScreen> {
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

    // Ejercicios de código para sistemas numéricos
    _codeExercises = [
      const _CodeExercise(
          title: 'Conversión Decimal a Binario',
          description:
              'Implementa una función que convierta un número decimal a binario',
          template:
              'def decimal_to_binary(n):\n    # Tu código aquí\n    return',
          expectedAnswer: 'bin(n)[2:]',
          hint: 'Usa divisiones sucesivas por 2 o la función bin() de Python'),
      const _CodeExercise(
          title: 'Conversión Binario a Decimal',
          description:
              'Implementa una función que convierta un número binario (string) a decimal',
          template:
              'def binary_to_decimal(binary_str):\n    # Tu código aquí\n    return',
          expectedAnswer: 'int(binary_str, 2)',
          hint: 'Multiplica cada dígito por la potencia correspondiente de 2'),
      const _CodeExercise(
          title: 'Complemento a 2',
          description:
              'Implementa una función que calcule el complemento a 2 de un número binario',
          template:
              'def complemento_dos(binary_str, bits=8):\n    # Tu código aquí\n    return',
          expectedAnswer:
              'format((1 << bits) - int(binary_str, 2), f"0{bits}b")',
          hint: 'Invierte los bits y suma 1, o usa (2^n - número_original)'),
      const _CodeExercise(
          title: 'Conversión Decimal a Hexadecimal',
          description:
              'Implementa una función que convierta un número decimal a hexadecimal',
          template: 'def decimal_to_hex(n):\n    # Tu código aquí\n    return',
          expectedAnswer: 'hex(n)[2:]',
          hint: 'Usa divisiones sucesivas por 16 o la función hex() de Python'),
    ];

    _codeAnswers = List<String>.filled(_codeExercises.length, '');

    _quiz = [
      const _QuizQuestion(
          text: '¿Cuál es la representación binaria del número decimal 25?',
          options: ['11001', '10111', '11010', '10101'],
          correctIndex: 0),
      const _QuizQuestion(
          text:
              '¿Cuántos bits se necesitan para representar el número decimal 255?',
          options: ['7 bits', '8 bits', '9 bits', '16 bits'],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'En el sistema hexadecimal, ¿qué valor representa la letra F?',
          options: ['14', '15', '16', '10'],
          correctIndex: 1),
      const _QuizQuestion(
          text: '¿Cuál es el valor decimal del número binario 1101?',
          options: ['11', '12', '13', '14'],
          correctIndex: 2),
      const _QuizQuestion(
          text:
              'En complemento a 2 con 4 bits, ¿cómo se representa el número -3?',
          options: ['1011', '1100', '1101', '1110'],
          correctIndex: 2),
      const _QuizQuestion(
          text:
              '¿Cuál es el rango de números enteros que se pueden representar con 8 bits en complemento a 2?',
          options: ['-127 a 128', '-128 a 127', '-255 a 256', '0 a 255'],
          correctIndex: 1),
      const _QuizQuestion(
          text:
              'En punto flotante IEEE 754 de 32 bits, ¿cuántos bits se usan para el exponente?',
          options: ['7 bits', '8 bits', '9 bits', '23 bits'],
          correctIndex: 1),
      const _QuizQuestion(
          text:
              '¿Cuál es la representación hexadecimal del número decimal 255?',
          options: ['FE', 'FF', '100', 'EF'],
          correctIndex: 1),
      const _QuizQuestion(
          text: 'En el sistema octal, ¿cuál es la base numérica utilizada?',
          options: ['6', '7', '8', '9'],
          correctIndex: 2),
      const _QuizQuestion(
          text:
              '¿Qué problema principal resuelve la representación en complemento a 2?',
          options: [
            'Ahorra espacio de memoria',
            'Simplifica las operaciones de suma y resta',
            'Permite números más grandes',
            'Mejora la velocidad de cálculo'
          ],
          correctIndex: 1),
      const _QuizQuestion(
          text:
              'En una representación de punto flotante, ¿qué componente determina la precisión del número?',
          options: ['El bit de signo', 'El exponente', 'La mantisa', 'El bias'],
          correctIndex: 2),
      const _QuizQuestion(
          text: '¿Cuál es el valor decimal del número octal 377?',
          options: ['255', '256', '377', '511'],
          correctIndex: 0),
    ];
    _answers = List<int?>.filled(_quiz.length, null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('3.1.4 Sistemas Numéricos'),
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
          'Sistemas posicionales: representación de números en diferentes bases.',
          'Conversiones: algoritmos para cambiar entre sistemas numéricos.',
          'Representación con signo: métodos para manejar números negativos.',
          'Complemento a 2: estándar para aritmética entera en computadores.',
          'Punto flotante: representación de números reales con precisión finita.',
          'Aplicaciones prácticas: optimización de memoria y operaciones.',
        ]),

        // FUNDAMENTOS DE SISTEMAS NUMÉRICOS
        _sectionCard('Fundamentos de Sistemas Posicionales', [
          'Un sistema numérico posicional usa una base para determinar el valor de cada dígito según su posición.',
          '',
          'Características generales:',
          '• Base (radix): número de símbolos diferentes disponibles',
          '• Posición: cada posición representa una potencia de la base',
          '• Valor: suma de (dígito × base^posición) para cada posición',
          '',
          'Sistema decimal (base 10):',
          '• Símbolos: 0, 1, 2, 3, 4, 5, 6, 7, 8, 9',
          '• Ejemplo: 1234₁₀ = 1×10³ + 2×10² + 3×10¹ + 4×10⁰',
          '• Es el sistema natural para humanos',
          '',
          'Importancia en computación:',
          '• Los computadores procesan información en base 2',
          '• Otros sistemas facilitan la representación compacta',
          '• Las conversiones son fundamentales para programación',
        ]),

        _exampleCard(children: [
          const Text('Ejemplo de Valor Posicional',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('Base 10: 532 = 5×10² + 3×10¹ + 2×10⁰ = 500 + 30 + 2'),
          _bullet(
              'Base 2: 1011₂ = 1×2³ + 0×2² + 1×2¹ + 1×2⁰ = 8 + 0 + 2 + 1 = 11₁₀'),
          _bullet('Base 16: 2A₁₆ = 2×16¹ + 10×16⁰ = 32 + 10 = 42₁₀'),
        ]),

        // SISTEMA BINARIO
        _sectionCard('Sistema Binario (Base 2)', [
          'El sistema fundamental de los computadores digitales.',
          '',
          'Características:',
          '• Símbolos: 0 y 1 (bits)',
          '• Cada posición representa una potencia de 2',
          '• Directamente implementable con circuitos digitales',
          '',
          'Conversión decimal a binario:',
          'Método de divisiones sucesivas:',
          '1. Dividir el número entre 2',
          '2. El residuo es el siguiente bit (de derecha a izquierda)',
          '3. Continuar con el cociente hasta que sea 0',
          '',
          'Conversión binario a decimal:',
          'Método de suma posicional:',
          '1. Multiplicar cada bit por su potencia de 2 correspondiente',
          '2. Sumar todos los resultados',
          '',
          'Operaciones básicas:',
          '• Suma binaria: 0+0=0, 0+1=1, 1+0=1, 1+1=10',
          '• Resta binaria: 0-0=0, 1-0=1, 1-1=0, 0-1=requiere préstamo',
        ]),

        _exampleCard(children: [
          const Text('Conversión 25₁₀ a Binario',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('25 ÷ 2 = 12, residuo 1'),
          _bullet('12 ÷ 2 = 6, residuo 0'),
          _bullet('6 ÷ 2 = 3, residuo 0'),
          _bullet('3 ÷ 2 = 1, residuo 1'),
          _bullet('1 ÷ 2 = 0, residuo 1'),
          _bullet('Resultado: 11001₂'),
        ]),

        // SISTEMA OCTAL
        _sectionCard('Sistema Octal (Base 8)', [
          'Sistema intermedio útil para agrupar bits de manera eficiente.',
          '',
          'Características:',
          '• Símbolos: 0, 1, 2, 3, 4, 5, 6, 7',
          '• Cada dígito octal representa exactamente 3 bits binarios',
          '• Facilita la lectura de números binarios largos',
          '',
          'Conversiones directas:',
          'Binario a octal: agrupar de 3 en 3 bits desde la derecha',
          'Octal a binario: cada dígito octal = 3 bits binarios',
          '',
          'Tabla de conversión básica:',
          '• 0₈ = 000₂, 1₈ = 001₂, 2₈ = 010₂, 3₈ = 011₂',
          '• 4₈ = 100₂, 5₈ = 101₂, 6₈ = 110₂, 7₈ = 111₂',
          '',
          'Uso histórico:',
          '• Común en sistemas Unix antiguos para permisos',
          '• Notación compacta para valores binarios',
          '• Menos usado actualmente que hexadecimal',
        ]),

        // SISTEMA HEXADECIMAL
        _sectionCard('Sistema Hexadecimal (Base 16)', [
          'El sistema más utilizado en programación para representar datos binarios.',
          '',
          'Características:',
          '• Símbolos: 0-9, A-F (donde A=10, B=11, C=12, D=13, E=14, F=15)',
          '• Cada dígito hexadecimal representa exactamente 4 bits binarios',
          '• Notación compacta y legible para programadores',
          '',
          'Ventajas del sistema hexadecimal:',
          '• Un byte (8 bits) se representa con exactamente 2 dígitos hex',
          '• Conversión directa con binario sin cálculos complejos',
          '• Ampliamente usado en direcciones de memoria, colores, etc.',
          '',
          'Conversiones directas:',
          'Binario a hexadecimal: agrupar de 4 en 4 bits desde la derecha',
          'Hexadecimal a binario: cada dígito hex = 4 bits binarios',
          '',
          'Aplicaciones prácticas:',
          '• Direcciones de memoria: 0x7FFF0000',
          '• Colores en web: #FF5733',
          '• Códigos de error y debugging',
          '• Representación de datos en hexdumps',
        ]),

        _exampleCard(children: [
          const Text('Conversiones Hexadecimales',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('255₁₀ = FF₁₆ = 11111111₂'),
          _bullet('1101₂ = D₁₆ = 13₁₀'),
          _bullet('2A₁₆ = 0010 1010₂ = 42₁₀'),
          _bullet('Un byte: 10110011₂ = B3₁₆ = 179₁₀'),
        ]),

        // REPRESENTACIÓN CON SIGNO
        _sectionCard('Representación de Números con Signo', [
          'Los computadores necesitan métodos para representar números negativos.',
          '',
          'Signo y magnitud:',
          '• El bit más significativo indica el signo (0=positivo, 1=negativo)',
          '• Los bits restantes representan la magnitud',
          '• Problema: dos representaciones para cero (+0 y -0)',
          '• Problemas en operaciones aritméticas',
          '',
          'Complemento a 1:',
          '• Número negativo = inversión de todos los bits del positivo',
          '• Ejemplo: +5 = 0101, -5 = 1010 (en 4 bits)',
          '• Aún tiene problema del doble cero',
          '• Aritmética requiere ajustes especiales',
          '',
          'Complemento a 2 (estándar actual):',
          '• Número negativo = complemento a 1 + 1',
          '• O equivalentemente: 2ⁿ - número_positivo',
          '• Un solo cero, aritmética simple y natural',
          '• Rango asimétrico: [-2ⁿ⁻¹, 2ⁿ⁻¹-1]',
        ]),

        _exampleCard(children: [
          const Text('Complemento a 2 (8 bits)',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('+5 = 00000101'),
          _bullet('-5: paso 1 (complemento a 1) = 11111010'),
          _bullet('-5: paso 2 (sumar 1) = 11111011'),
          _bullet('Verificación: 11111011₂ = 256 - 5 = 251₁₀ ≡ -5 (mod 256)'),
        ]),

        // COMPLEMENTO A 2 DETALLADO
        _sectionCard('Complemento a 2: Análisis Profundo', [
          'El método estándar para representar enteros con signo en computadores.',
          '',
          'Ventajas del complemento a 2:',
          '• Suma y resta usan el mismo circuito aritmético',
          '• No hay problema del doble cero',
          '• Detección de overflow es simple',
          '• Extensión de signo es trivial',
          '',
          'Cálculo rápido:',
          'Para obtener -x en complemento a 2:',
          '1. Encontrar el bit menos significativo en 1',
          '2. Copiar ese bit y todos los 0s a su derecha',
          '3. Invertir todos los bits a la izquierda',
          '',
          'Rangos por número de bits:',
          '• 4 bits: -8 a +7',
          '• 8 bits: -128 a +127',
          '• 16 bits: -32,768 a +32,767',
          '• 32 bits: -2,147,483,648 a +2,147,483,647',
          '',
          'Identificación de números negativos:',
          '• Si el bit más significativo es 1, el número es negativo',
          '• Para obtener su valor: calcular complemento a 2 del resultado',
        ]),

        // REPRESENTACIÓN DE FRACCIONES
        _sectionCard('Representación de Números Fraccionarios', [
          'Extensión de sistemas posicionales para manejar partes fraccionarias.',
          '',
          'Punto fijo binario:',
          '• Posiciones a la derecha del punto representan potencias negativas de 2',
          '• Ejemplo: 101.011₂ = 1×2² + 0×2¹ + 1×2⁰ + 0×2⁻¹ + 1×2⁻² + 1×2⁻³',
          '• = 4 + 0 + 1 + 0 + 0.25 + 0.125 = 5.375₁₀',
          '',
          'Limitaciones del punto fijo:',
          '• Rango fijo de valores representables',
          '• Trade-off entre rango y precisión',
          '• Desperdicio de bits para números muy grandes o muy pequeños',
          '',
          'Conversión de fracciones decimales a binarias:',
          '1. Multiplicar la parte fraccionaria por 2',
          '2. El dígito entero es el siguiente bit fraccionario',
          '3. Continuar con la nueva parte fraccionaria',
          '4. Repetir hasta obtener 0 o la precisión deseada',
          '',
          'Nota importante:',
          'Algunas fracciones decimales exactas no tienen representación binaria exacta.',
        ]),

        _exampleCard(children: [
          const Text('Conversión 0.625₁₀ a Binario',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('0.625 × 2 = 1.25 → bit 1, fracción 0.25'),
          _bullet('0.25 × 2 = 0.5 → bit 0, fracción 0.5'),
          _bullet('0.5 × 2 = 1.0 → bit 1, fracción 0.0'),
          _bullet('Resultado: 0.101₂'),
          _bullet(
              'Verificación: 1×2⁻¹ + 0×2⁻² + 1×2⁻³ = 0.5 + 0 + 0.125 = 0.625'),
        ]),

        // PUNTO FLOTANTE IEEE 754
        _sectionCard('Representación en Punto Flotante IEEE 754', [
          'Estándar internacional para representar números reales en computadores.',
          '',
          'Formato IEEE 754 de 32 bits (float):',
          '• 1 bit de signo (S)',
          '• 8 bits de exponente sesgado (E)',
          '• 23 bits de mantisa fraccionaria (M)',
          '',
          'Formato IEEE 754 de 64 bits (double):',
          '• 1 bit de signo (S)',
          '• 11 bits de exponente sesgado (E)',
          '• 52 bits de mantisa fraccionaria (M)',
          '',
          'Interpretación del valor:',
          '• Valor = (-1)^S × (1 + M/2²³) × 2^(E-127) para 32 bits',
          '• El "1 +" implícito aprovecha que números normalizados empiezan con 1',
          '• Bias de 127 (32 bits) o 1023 (64 bits) permite exponentes negativos',
          '',
          'Casos especiales:',
          '• E=0, M=0: Cero positivo o negativo',
          '• E=255, M=0: Infinito positivo o negativo',
          '• E=255, M≠0: NaN (Not a Number)',
          '• E=0, M≠0: Números desnormalizados (muy pequeños)',
        ]),

        _exampleCard(children: [
          const Text('Ejemplo IEEE 754 (32 bits)',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('Representar 5.75₁₀:'),
          _bullet('5.75₁₀ = 101.11₂ = 1.0111₂ × 2²'),
          _bullet('Signo: 0 (positivo)'),
          _bullet('Exponente: 2 + 127 = 129 = 10000001₂'),
          _bullet('Mantisa: 01110000000000000000000₂'),
          _bullet('Resultado: 0 10000001 01110000000000000000000'),
        ]),

        // APLICACIONES PRÁCTICAS
        _sectionCard('Aplicaciones Prácticas en Programación', [
          'Los sistemas numéricos tienen aplicaciones directas en programación.',
          '',
          'Operaciones bitwise:',
          '• AND (&): máscara de bits para extraer campos',
          '• OR (|): establecer bits específicos',
          '• XOR (^): inversión selectiva, detección de cambios',
          '• Shift (<<, >>): multiplicación/división rápida por potencias de 2',
          '',
          'Optimizaciones comunes:',
          '• Multiplicar por 2ⁿ: shift left n posiciones',
          '• Dividir por 2ⁿ: shift right n posiciones',
          '• Módulo 2ⁿ: AND con (2ⁿ - 1)',
          '• Verificar si es potencia de 2: n & (n-1) == 0',
          '',
          'Representación de datos:',
          '• Colores RGB: 0xFF5733 = (255, 87, 51)',
          '• Direcciones de memoria: 0x7FFF0000',
          '• Flags y configuraciones: cada bit representa una opción',
          '• Protocolos de red: campos empaquetados en bytes',
          '',
          'Consideraciones de rendimiento:',
          '• Alineación de memoria en múltiplos de potencias de 2',
          '• Tamaños de buffer como potencias de 2',
          '• Hash tables con tamaño potencia de 2',
        ]),

        _exampleCard(children: [
          const Text('Operaciones Bitwise Útiles',
              style:
                  TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 6),
          _bullet('Verificar bit n: valor & (1 << n)'),
          _bullet('Establecer bit n: valor | (1 << n)'),
          _bullet('Limpiar bit n: valor & ~(1 << n)'),
          _bullet('Alternar bit n: valor ^ (1 << n)'),
          _bullet('Número par: n & 1 == 0'),
          _bullet('Potencia de 2: n > 0 && (n & (n-1)) == 0'),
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
        _title('Ejercicios de Código - Sistemas Numéricos'),
        _text(
            'Implementa las funciones solicitadas aplicando los conceptos de sistemas numéricos.'),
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
        _title('Examen de Validación - Sistemas Numéricos'),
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
        'id': 'world3:sistemas_numericos:exam',
        'title': 'Examen Sistemas Numéricos',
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
            Text('Sistemas Numéricos (Avanzado)',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700, color: accent)),
            const SizedBox(height: 10),
            const Text(
              'Representación y conversión entre sistemas binario, octal, hexadecimal, manejo de signos, complemento a 2 y punto flotante en computadores.',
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
