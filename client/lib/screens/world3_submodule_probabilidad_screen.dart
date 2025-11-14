import 'package:flutter/material.dart';
import 'test_screen_probabilidad.dart';

class World3SubmoduleProbabilidadScreen extends StatelessWidget {
  const World3SubmoduleProbabilidadScreen({super.key});

  Widget _theoryCard(String title, String desc) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFAB47BC))),
            const SizedBox(height: 8),
            Text(desc,
                style: const TextStyle(color: Colors.white70, fontSize: 15)),
          ],
        ),
      ),
    );
  }

  Widget _exerciseCard(String title, List<Widget> steps) {
    return Card(
      color: const Color(0xFF171717),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFAB47BC))),
            const SizedBox(height: 8),
            ...steps
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Probabilidad y Estadística'),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _theoryCard('Eventos y espacio muestral',
              'El espacio muestral Ω es el conjunto de todos los resultados posibles de un experimento aleatorio. Un evento es cualquier subconjunto de Ω. Ejemplo: lanzar un dado justo. Ω = {1,2,3,4,5,6}. Evento A = {2,4,6} (número par).'),
          _theoryCard('Probabilidad condicional & regla de la multiplicación',
              'La probabilidad condicional P(A|B) representa la probabilidad de A dado que B ha ocurrido: P(A|B)=P(A∩B)/P(B) si P(B)>0. La regla de la multiplicación se obtiene: P(A∩B)=P(A|B)P(B). Útil para cadenas de dependencias y Bayes.'),
          _theoryCard('Distribuciones discretas (Binomial y Uniforme)',
              'Distribución Binomial: P(X=k) = C(n,k) p^k (1-p)^{n-k} para k éxitos en n ensayos independientes con probabilidad p. Uniforme discreta: todos los resultados tienen la misma probabilidad 1/|Ω|.'),
          _theoryCard('Medidas: esperanza, mediana y varianza',
              'Esperanza (media) E[X] = Σ x·P(X=x). Varianza Var(X)=E[(X−E[X])^2]=E[X^2]−E[X]^2. Desviación estándar = sqrt(Var(X)). La mediana es el valor que divide la distribución en dos mitades con probabilidad 0.5.'),
          _theoryCard('Aplicación en algoritmos probabilísticos',
              'Técnicas: sampling aleatorio, Monte Carlo y algoritmos randomizados (p. ej., QuickSort randomized). La probabilidad ayuda a estimar tiempos esperados y a diseñar heurísticas robustas ante entradas adversas.'),

          // Exercises / worked examples
          _exerciseCard(
              'Ejercicio 1 — Dado justo: probabilidad de obtener par', [
            const Text(
                'Problema: Al lanzar un dado justo, ¿cuál es la probabilidad de obtener un número par?'),
            const SizedBox(height: 8),
            const Text('Solución paso a paso:',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            const Text('1) Identificar Ω = {1,2,3,4,5,6}.',
                style: TextStyle(color: Colors.white70)),
            const Text('2) Evento A = {2,4,6}.',
                style: TextStyle(color: Colors.white70)),
            const Text(
                '3) |Ω| = 6, |A| = 3, y el dado es justo, por tanto P(A) = |A|/|Ω| = 3/6 = 1/2.',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            const Text(
                'Interpretación: hay un 50% de probabilidad de obtener un número par.',
                style: TextStyle(color: Colors.white60)),
          ]),

          _exerciseCard('Ejercicio 2 — Probabilidad condicional y Bayes', [
            const Text(
                'Problema: En una bolsa hay 3 bolas rojas y 2 azules. Se extrae una bola y sin devolverla se extrae otra. ¿Cuál es la probabilidad de que la segunda sea azul dado que la primera fue roja?'),
            const SizedBox(height: 8),
            const Text('Solución paso a paso:',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            const Text('1) Estado inicial: 3R,2A → P(B1=R)=3/5.',
                style: TextStyle(color: Colors.white70)),
            const Text(
                '2) Si la primera es roja (ocurrió), quedan 2R,2A → ahora P(B2=A | B1=R) = 2/4 = 1/2.',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            const Text('Conclusión: P(segundo azul | primero rojo) = 1/2.',
                style: TextStyle(color: Colors.white60)),
          ]),

          _exerciseCard('Ejercicio 3 — Binomial (aplicación)', [
            const Text(
                'Problema: En una serie de 5 ensayos independientes con p=0.2 de éxito en cada ensayo, ¿cuál es la probabilidad de obtener exactamente 2 éxitos?'),
            const SizedBox(height: 8),
            const Text('Solución paso a paso:',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            const Text(
                '1) Usamos la fórmula binomial: P(X=k)=C(n,k) p^k (1-p)^{n-k}. Aquí n=5, k=2, p=0.2.',
                style: TextStyle(color: Colors.white70)),
            const Text('2) C(5,2)=10. p^2 = 0.04. (1-p)^{3} = 0.8^3 = 0.512.',
                style: TextStyle(color: Colors.white70)),
            const Text(
                '3) P = 10 * 0.04 * 0.512 = 10 * 0.02048 = 0.2048 ≈ 0.205.',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            const Text(
                'Interpretación: ~20.5% de probabilidad de exactamente 2 éxitos en 5 ensayos.',
                style: TextStyle(color: Colors.white60)),
          ]),
          const SizedBox(height: 18),
          // Recap / recomendaciones
          _theoryCard('Resumen y recomendaciones',
              'Revisa los conceptos de espacio muestral, eventos, probabilidad condicional y distribuciones discretas. Practica con problemas pequeños (dados, monedas, bolsas) antes de abordar modelos más complejos.'),

          const SizedBox(height: 12),
          Center(
            child: ElevatedButton.icon(
              icon: const Icon(Icons.quiz, color: Color(0xFFAB47BC)),
              label: const Text('Ir a examen'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E1E1E),
                foregroundColor: const Color(0xFFAB47BC),
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                side: const BorderSide(color: Color(0xFFAB47BC)),
              ),
              onPressed: () {
                // ignore: avoid_print
                print(
                    'World3SubmoduleProbabilidadScreen: Ir a examen pressed -> pushing exam-only route');
                Navigator.of(context).push(MaterialPageRoute(builder: (_) {
                  return Scaffold(
                    backgroundColor: const Color(0xFF121212),
                    appBar: AppBar(
                      title: const Text('Examen — Probabilidad'),
                      backgroundColor: const Color(0xFF121212),
                      elevation: 0,
                    ),
                    body: const Padding(
                      padding: EdgeInsets.all(18.0),
                      child: TestProbExam(),
                    ),
                  );
                }));
              },
            ),
          ),
          const SizedBox(height: 26),
        ],
      ),
    );
  }
}
