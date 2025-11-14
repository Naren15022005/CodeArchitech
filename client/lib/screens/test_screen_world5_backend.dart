import 'package:flutter/material.dart';
import '../services/progress_tracker.dart';

class TestScreenWorld5Backend extends StatefulWidget {
  const TestScreenWorld5Backend(
      {super.key, this.submoduleKey = 'Mundo5: Fundamentos Backend'});
  final String submoduleKey;

  @override
  State<TestScreenWorld5Backend> createState() =>
      _TestScreenWorld5BackendState();
}

class _QuizQuestion {
  final String q;
  final List<String> options;
  final int correct;
  _QuizQuestion(this.q, this.options, this.correct);
}

class _TestScreenWorld5BackendState extends State<TestScreenWorld5Backend> {
  late final List<_QuizQuestion> _qs;

  List<_QuizQuestion> _qsFor51() => [
        _QuizQuestion(
            '¿Qué hace el backend?',
            [
              'Renderiza UI',
              'Almacena y procesa lógica',
              'Sólo envía emails',
              'Controla el DOM'
            ],
            1),
        _QuizQuestion(
            '¿Qué es una API?',
            [
              'Interfaz entre cliente y servidor',
              'Solo una base de datos',
              'Un tipo de servidor'
            ],
            0),
        _QuizQuestion(
            '¿Qué método HTTP se usa típicamente para crear recursos?',
            ['GET', 'POST', 'DELETE'],
            1),
        _QuizQuestion(
            '¿Cuál es una ventaja principal de WebSockets?',
            [
              'Comunicación solo del cliente al servidor',
              'Comunicación bidireccional y baja latencia',
              'Uso de XML obligado'
            ],
            1),
        _QuizQuestion(
            '¿Qué es JWT en el contexto de sesiones?',
            [
              'Un tipo de cookie',
              'Un token firmado para autenticación sin estado',
              'Un método de encriptación simétrica'
            ],
            1),
        _QuizQuestion(
            '¿Qué diferencia principal tiene GraphQL respecto a REST?',
            [
              'GraphQL obliga a múltiples endpoints',
              'GraphQL permite al cliente especificar qué campos pedir',
              'GraphQL solo usa XML'
            ],
            1),
        _QuizQuestion(
            '¿Cuál es una característica de microservicios?',
            [
              'Todo está en un solo proyecto',
              'Servicios independientes comunicándose por red',
              'No se pueden escalar separadamente'
            ],
            1),
        _QuizQuestion('¿Qué capa suele contener la lógica de negocio?',
            ['Controlador', 'Servicio', 'Repositorio'], 1),
        // additional 5.1 questions
        _QuizQuestion(
            '¿Cuál es una diferencia típica entre cookies de sesión y JWT?',
            [
              'Cookies almacenan sesión en el servidor; JWT es un token autocontenible enviado por el cliente',
              'JWT obliga a usar HTTPS mientras las cookies no',
              'Cookies no pueden expirar'
            ],
            0),
        _QuizQuestion('¿Cuál de estos métodos HTTP es idempotente?',
            ['POST', 'PUT', 'PATCH'], 1),
        _QuizQuestion(
            '¿Qué código HTTP es más apropiado tras crear un recurso correctamente?',
            ['200 OK', '201 Created', '404 Not Found'],
            1),
        _QuizQuestion(
            '¿Qué característica distingue a SOAP de REST?',
            [
              'SOAP está basado en XML y tiene un estándar de mensajes más rígido',
              'SOAP solo funciona sobre WebSockets',
              'REST siempre requiere un WSDL'
            ],
            0),
        _QuizQuestion(
            '¿Por qué es importante usar HTTPS en APIs públicas?',
            [
              'Para cifrar el tráfico y proteger credenciales y datos en tránsito',
              'Porque reduce la latencia a cero',
              'Porque evita la necesidad de autenticación'
            ],
            0),
        _QuizQuestion(
            'En un flujo típico con sesiones basadas en cookies, ¿dónde se guarda la sesión del usuario?',
            [
              'En el cliente dentro de una cookie; el servidor mantiene el estado asociado a la cookie',
              'Siempre en la URL',
              'Nunca en el servidor'
            ],
            0),
      ];

  List<_QuizQuestion> _qsFor52() => [
        _QuizQuestion(
            '¿Qué lenguaje suele ser la opción natural para aplicaciones I/O intensivas?',
            ['Java', 'Node.js (JavaScript)', 'C#'],
            1),
        _QuizQuestion(
            '¿Qué framework es conocido por ser un "framework completo" que incluye ORM y admin out-of-the-box?',
            ['Flask', 'Django', 'Fastify'],
            1),
        _QuizQuestion(
            '¿Cuál es el propósito principal de un middleware en frameworks como Express o ASP.NET?',
            [
              'Reemplazar la base de datos',
              'Interceptar requests/responses (logging, auth, CORS)',
              'Compilar el código'
            ],
            1),
        _QuizQuestion(
            '¿Qué ventaja importante aportan lenguajes con tipado estático (ej. Java, C#)?',
            [
              'Chequeo de tipos en tiempo de compilación y mayor seguridad en grandes bases de código',
              'Menor rendimiento en producción',
              'Imposibilidad de programación orientada a objetos'
            ],
            0),
        _QuizQuestion(
            '¿Qué es un ORM?',
            [
              'Una herramienta para mapear objetos a tablas relacionales',
              'Un servidor web',
              'Un tipo de base de datos'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es una buena práctica al estructurar un proyecto backend para mantenibilidad?',
            [
              'Poner toda la lógica en un único archivo',
              'Dividir en controllers, services y repositories',
              'Evitar tests unitarios'
            ],
            1),
      ];

  List<_QuizQuestion> _qsFor53() => [
        _QuizQuestion(
            '¿Cuál de las propiedades ACID garantiza que una transacción es "todo o nada"?',
            ['Atomicidad', 'Consistencia', 'Durabilidad'],
            0),
        _QuizQuestion(
            '¿Qué tipo de JOIN devuelve solo las filas que tienen coincidencia en ambas tablas?',
            ['LEFT JOIN', 'INNER JOIN', 'FULL JOIN'],
            1),
        _QuizQuestion(
            '¿Para qué se usan principalmente los índices en bases de datos?',
            [
              'Para acelerar búsquedas y filtrados sobre columnas específicas',
              'Para reducir el tamaño de la base de datos',
              'Para almacenar archivos binarios'
            ],
            0),
        _QuizQuestion(
            '¿Qué objetivo tiene la normalización en bases de datos relacionales?',
            [
              'Reducir la redundancia y dependencias anómalas de datos',
              'Aumentar la duplicación de datos para rapidez',
              'Eliminar todas las relaciones entre tablas'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es una ventaja típica de bases NoSQL frente a bases relacionales?',
            [
              'Esquemas flexibles y fácil escalado horizontal',
              'Garantizan transacciones ACID por defecto',
              'Requieren menos memoria para índices'
            ],
            0),
        _QuizQuestion(
            '¿Qué nivel de aislamiento evita lecturas "sucias" (dirty reads)?',
            ['Read Uncommitted', 'Read Committed', 'Unrepeatable Read'],
            1),
        // Additional questions for 5.3: deeper persistence topics
        _QuizQuestion(
            '¿Qué significa que una operación de base de datos sea "transaccional"?',
            [
              'Que se ejecuta en background sin confirmar',
              'Que forma parte de una unidad lógica de trabajo que se confirma o revierte completa',
              'Que no requiere conexión a la base de datos'
            ],
            1),
        _QuizQuestion(
            'Según el teorema CAP, ¿qué tres garantías se consideran y cuál es dificil de mantener al distribuir una base de datos?',
            [
              'Consistencia, Disponibilidad, Tolerancia a Particiones; es difícil tener las tres simultáneamente',
              'CPU, Ancho de banda, Particiones; es difícil tener CPU alta',
              'Concurrencia, Atomicidad, Persistencia; es difícil tener Concurrencia'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es la diferencia principal entre replicación y particionado (sharding)?',
            [
              'Replicación copia los datos entre nodos; sharding divide los datos entre nodos',
              'Replicación divide los datos; sharding solo hace backups',
              'No hay diferencia, son sinónimos'
            ],
            0),
        _QuizQuestion(
            '¿Qué técnica es adecuada para recuperar datos ante corrupción o pérdida accidental?',
            ['Indexación', 'Backups periódicos y restores', 'Normalización'],
            1),
        _QuizQuestion(
            '¿Qué forma normal evita las dependencias transitorias entre columnas?',
            ['1NF', '2NF', '3NF'],
            2),
        _QuizQuestion(
            '¿Qué beneficio ofrecen índices compuestos frente a índices simples?',
            [
              'Mejoran consultas que filtran/ordenan por múltiples columnas en el mismo orden',
              'Reducen la necesidad de backups',
              'Eliminan la necesidad de joins'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es la diferencia básica entre bloqueo optimista y pesimista?',
            [
              'Optimista asume pocas colisiones y comprueba al escribir; pesimista bloquea recursos desde el inicio',
              'Optimista siempre bloquea; pesimista nunca bloquea',
              'No aplican a bases de datos'
            ],
            0),
        _QuizQuestion(
            '¿Qué práctica suele mejorar el rendimiento en consultas de lectura intensiva sin afectar la consistencia en tiempo real?',
            [
              'Aumentar la normalización',
              'Usar replicas de solo-lectura / caches',
              'Eliminar índices'
            ],
            1),
        _QuizQuestion(
            '¿Qué implica una estrategia de "backup incremental"?',
            [
              'Cada backup guarda sólo los cambios desde el backup anterior',
              'Cada backup es una copia completa de la base de datos siempre',
              'No guarda cambios, solo elimina registros obsoletos'
            ],
            0),
      ];

  List<_QuizQuestion> _buildQsForSubmodule(String key) {
    final k = key.toLowerCase();
    if (k.contains('5.1') || k.contains('fundamentos')) return _qsFor51();
    if (k.contains('5.2') || k.contains('lenguajes')) return _qsFor52();
    if (k.contains('5.3') || k.contains('persistencia')) return _qsFor53();
    if (k.contains('5.4') || k.contains('orm')) return _qsFor54();
    if (k.contains('5.5') ||
        k.contains('seguridad') ||
        k.contains('autenticaci')) return _qsFor55();
    if (k.contains('5.6') || k.contains('api') || k.contains('apis'))
      return _qsFor56();
    if (k.contains('5.7') || k.contains('optimiz') || k.contains('escalab'))
      return _qsFor57();
    if (k.contains('5.8') || k.contains('testing') || k.contains('pruebas'))
      return _qsFor58();
    if (k.contains('5.9') ||
        k.contains('devops') ||
        k.contains('docker') ||
        k.contains('ci')) return _qsFor59();
    // default fallback: fundamentals
    return _qsFor51();
  }

  List<_QuizQuestion> _qsFor54() => [
        _QuizQuestion(
            '¿Qué es un ORM (Object-Relational Mapper)?',
            [
              'Una herramienta que mapea tablas SQL a objetos en código',
              'Un servidor de base de datos',
              'Un tipo de índice'
            ],
            0),
        _QuizQuestion(
            '¿Qué problema describe el patrón N+1 en ORMs?',
            [
              'Demasiadas consultas individuales por cada fila relacionada',
              'Uso excesivo de índices',
              'Pérdida de transacciones'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es la diferencia entre lazy loading y eager loading?',
            [
              'Lazy carga relaciones cuando se accede; eager las carga en la misma consulta',
              'Lazy carga siempre todo; eager no carga nada',
              'No aplican a ORMs'
            ],
            0),
        _QuizQuestion(
            '¿Por qué usar connection pooling en una app backend?',
            [
              'Reducir la sobrecarga de abrir/cerrar conexiones y mejorar concurrencia',
              'Para encriptar la conexión',
              'Para evitar el uso de transacciones'
            ],
            0),
        _QuizQuestion(
            '¿Cómo suele manejar un ORM las migraciones de esquema?',
            [
              'Mediante archivos de migración que aplican cambios incrementalmente',
              'Recreando la base de datos cada vez que arranca la app',
              'Usando sólo SQL en runtime sin versiones'
            ],
            0),
        _QuizQuestion(
            '¿Qué efecto puede tener usar consultas generadas sin parámetros en un ORM?',
            [
              'Mejor seguridad',
              'Inyección SQL y problemas de seguridad',
              'Mayor rendimiento'
            ],
            1),
        _QuizQuestion(
            '¿Qué práctica ayuda a evitar el N+1 cuando usas un ORM?',
            [
              'Usar eager loading / join fetching',
              'Eliminar índices',
              'Usar solo consultas por ID'
            ],
            0),
        _QuizQuestion(
            '¿Qué ventaja ofrece un query builder frente al SQL en crudo?',
            [
              'Mayor legibilidad y composición segura de consultas evitando inyección',
              'Siempre genera consultas más rápidas',
              'Elimina la necesidad de la base de datos'
            ],
            0),
        _QuizQuestion(
            '¿Cómo se relacionan las transacciones con el uso de ORMs?',
            [
              'El ORM puede ofrecer API para agrupar operaciones en una transacción que se confirmará o revertirá',
              'ORMs no permiten usar transacciones',
              'Transacciones siempre ocurren automáticamente sin control'
            ],
            0),
      ];

  List<_QuizQuestion> _qsFor55() => [
        _QuizQuestion(
            '¿Cuál es la diferencia entre autenticación y autorización?',
            [
              'Autenticación verifica identidad; autorización decide permisos',
              'Autenticación encripta datos; autorización los desencripta',
              'Son sinónimos'
            ],
            0),
        _QuizQuestion(
            '¿Por qué es importante hashear contraseñas con salt?',
            [
              'Para almacenar contraseñas en texto plano',
              'Para que cada contraseña tenga un valor único y dificultar ataques de rainbow table',
              'Para mejorar la velocidad de login'
            ],
            1),
        _QuizQuestion(
            '¿Qué ventaja proporciona HTTPS frente a HTTP?',
            [
              'Cifra el tráfico y protege credenciales y datos en tránsito',
              'Duplica la velocidad de transferencia',
              'Evita la necesidad de autenticación'
            ],
            0),
        _QuizQuestion(
            '¿Qué es OAuth en términos simples?',
            [
              'Un protocolo para delegar autorización a terceros sin compartir credenciales',
              'Un tipo de base de datos',
              'Un algoritmo de hashing'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es una buena práctica cuando se usan JWTs para autenticación?',
            [
              'Almacenar tokens muy largos sin expiración',
              'Usar expiraciones cortas y refrescar tokens mediante refresh tokens',
              'Enviar tokens en la URL'
            ],
            1),
        _QuizQuestion(
            '¿Qué técnica ayuda a mitigar ataques de fuerza bruta sobre endpoints de autenticación?',
            [
              'Rate limiting / throttling',
              'Aumentar el tamaño de la base de datos',
              'Eliminar validaciones'
            ],
            0),
        _QuizQuestion(
            '¿Dónde es más seguro almacenar refresh tokens en clientes web?',
            ['LocalStorage', 'En una httpOnly secure cookie', 'En la URL'],
            1),
        _QuizQuestion(
            '¿Qué práctica evita fugas de secretos en el código fuente?',
            [
              'Hardcodear secretos en el repositorio',
              'Usar variables de entorno y vaults',
              'Enviar secretos por email'
            ],
            1),
      ];

  List<_QuizQuestion> _qsFor56() => [
        _QuizQuestion(
            '¿Cuál es una diferencia clave entre REST y GraphQL?',
            [
              'REST usa múltiples endpoints; GraphQL expone un único endpoint donde el cliente solicita campos',
              'REST siempre es más rápido que GraphQL',
              'GraphQL no permite consultas anidadas'
            ],
            0),
        _QuizQuestion(
            '¿Qué significa que un endpoint sea idempotente?',
            [
              'Que múltiples llamadas con los mismos parámetros producen el mismo efecto que una sola',
              'Que sólo puede llamarse una vez',
              'Que no retorna datos'
            ],
            0),
        _QuizQuestion(
            '¿Qué código HTTP es el más apropiado para indicar que la tasa de peticiones ha sido superada?',
            [
              '429 Too Many Requests',
              '500 Internal Server Error',
              '403 Forbidden'
            ],
            0),
        _QuizQuestion(
            '¿Para qué sirve un API Gateway en una arquitectura de microservicios?',
            [
              'Un punto central para enrutar, autenticar, rate-limit y agregar servicios',
              'Una base de datos distribuida',
              'Un cliente HTTP'
            ],
            0),
        _QuizQuestion(
            '¿Qué header ayuda a controlar el caching en respuestas HTTP?',
            ['Cache-Control', 'X-Rate-Limit', 'Set-Cookie'],
            0),
        _QuizQuestion(
            '¿Qué es CORS y por qué se configura en las APIs?',
            [
              'Cross-Origin Resource Sharing — controla qué orígenes pueden acceder a recursos para proteger el browser',
              'Un tipo de base de datos en cache',
              'Un algoritmo de balancing'
            ],
            0),
        _QuizQuestion(
            '¿Qué formato se usa frecuentemente para documentar APIs y generar clientes automáticamente?',
            ['OpenAPI / Swagger', 'FTP', 'XML-RPC'],
            0),
        _QuizQuestion(
            '¿Qué práctica mejora la robustez de APIs públicas frente a picos de tráfico?',
            [
              'Eliminar autenticación',
              'Implementar rate limiting y circuit breakers',
              'Aumentar el timeout en el cliente'
            ],
            1),
        _QuizQuestion(
            '¿Qué significa HATEOAS en REST?',
            [
              'Hypermedia as the Engine of Application State — incluir enlaces en las respuestas para descubrir acciones disponibles',
              'Un protocolo de seguridad',
              'Un tipo de autenticación'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es una técnica para disminuir la latencia de APIs en respuestas repetidas?',
            [
              'Usar caching (CDN / HTTP caching headers)',
              'Aumentar la normalización',
              'Reemplazar HTTPS por HTTP'
            ],
            0),
      ];

  List<_QuizQuestion> _qsFor57() => [
        _QuizQuestion(
            '¿Cuál es una razón para crear un índice en una columna?',
            [
              'Acelerar búsquedas/consultas que filtran por esa columna',
              'Reducir la necesidad de backups',
              'Aumentar la duplicación de datos'
            ],
            0),
        _QuizQuestion(
            '¿Qué tipo de índice es útil para búsquedas por rango y ordering?',
            ['B-tree', 'Hash index', 'Bitmap con columnas grandes'],
            0),
        _QuizQuestion(
            '¿Cuál es una ventaja de usar cache (Redis / CDN) en la capa de lectura?',
            [
              'Reducir latencia y carga en la BD',
              'Eliminar la necesidad de transacciones',
              'Aumentar el tamaño de la base de datos'
            ],
            0),
        _QuizQuestion(
            '¿Qué diferencia hay entre sharding y replicación?',
            [
              'Sharding divide el dataset; replicación copia el mismo dataset en varios nodos',
              'Sharding copia datos; replicación borra datos',
              'No hay diferencia'
            ],
            0),
        _QuizQuestion(
            '¿Qué papel tiene un load balancer en escalabilidad?',
            [
              'Distribuir peticiones entre instancias para balancear carga y evitar hotspots',
              'Almacenar sesiones de usuario',
              'Crear índices automáticamente'
            ],
            0),
        _QuizQuestion(
            '¿Qué significa escalado horizontal frente a vertical?',
            [
              'Horizontal: añadir más máquinas; Vertical: aumentar recursos de la misma máquina',
              'Horizontal: añadir más CPU; Vertical: añadir más disco',
              'No hay diferencia'
            ],
            0),
        _QuizQuestion(
            '¿Qué herramienta te ayuda a entender por qué una consulta SQL es lenta?',
            ['EXPLAIN/EXPLAIN ANALYZE', 'VACUUM', 'ROLLBACK'],
            0),
        _QuizQuestion(
            '¿Cuál es un desafío de invalidar cachés en arquitecturas distribuidas?',
            [
              'Mantener coherencia entre cachés y la fuente de verdad (stale data)',
              'Aumentar la latencia de la base de datos',
              'Reducir la capacidad de replicación'
            ],
            0),
        _QuizQuestion(
            '¿Qué es autoscaling y cuándo es útil?',
            [
              'Ajustar el número de instancias automáticamente según la carga; útil en cargas variables/picos',
              'Agregar más índices cuando la carga aumenta',
              'Eliminar instancias automáticamente sin criterio'
            ],
            0),
        _QuizQuestion(
            '¿Qué práctica ayuda a reducir el uso de I/O en consultas frecuentes?',
            [
              'Denormalizar selectivamente / usar caches',
              'Aumentar la normalización',
              'Eliminar índices'
            ],
            0),
      ];

  List<_QuizQuestion> _qsFor58() => [
        _QuizQuestion(
            '¿Qué es una prueba unitaria (unit test)?',
            [
              'Una prueba que verifica el comportamiento de la unidad más pequeña de código aislada',
              'Una prueba que valida la interfaz de usuario completa',
              'Una prueba que sólo mide rendimiento'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es la diferencia clave entre pruebas unitarias e integradas (integration tests)?',
            [
              'Unitarias prueban componentes individuales aislados; integradas prueban la interacción entre componentes/sistemas',
              'Integradas son siempre más rápidas que unitarias',
              'Unitarias requieren desplegar la app en producción'
            ],
            0),
        _QuizQuestion(
            '¿Qué es un mock o stub en testing?',
            [
              'Un doble de prueba que simula dependencias externas para controlar respuestas y aislamiento',
              'Una herramienta para medir cobertura',
              'Un tipo de base de datos de pruebas'
            ],
            0),
        _QuizQuestion(
            '¿Qué práctica ayuda a reducir la interdependencia entre tests y minimizar flakes?',
            [
              'Aislar tests, usar fixtures limpias y limpiar estado entre pruebas',
              'Ejecutar todos los tests en paralelo sin control',
              'Compartir una única base de datos mutable entre todos los tests'
            ],
            0),
        _QuizQuestion(
            '¿Qué es el "test pyramid" y cuál es su recomendación habitual?',
            [
              'Mayor número de unit tests, menos integration tests, y aún menos end-to-end tests',
              'Solo ejecutar end-to-end tests para todo',
              'Evitar unit tests y centrarse en pruebas manuales'
            ],
            0),
        _QuizQuestion(
            '¿Qué problema describe una prueba "flaky"?',
            [
              'Un test que pasa o falla de forma intermitente sin cambios en el código',
              'Un test que nunca termina',
              'Un test que mide rendimiento'
            ],
            0),
        _QuizQuestion(
            '¿Por qué integrar pruebas en un pipeline CI? ',
            [
              'Para detectar regresiones temprano y bloquear merges con fallos',
              'Para aumentar la complejidad del deploy',
              'Para reducir la frecuencia de merges'
            ],
            0),
        _QuizQuestion(
            '¿Qué mide típicamente la cobertura de código (code coverage)?',
            [
              'El porcentaje de líneas/ramas ejecutadas por tests — útil pero no suficiente para calidad',
              'La velocidad de ejecución de la app',
              'La cantidad de memoria usada por tests'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es una buena estrategia para probar interacciones con bases de datos en tests?',
            [
              'Usar bases de datos en memoria o fixtures dedicadas y limpiar/transacciones por test',
              'Apuntar los tests a la base de datos de producción',
              'Evitar tests y confiar en el monitoreo en producción'
            ],
            0),
        _QuizQuestion(
            '¿Qué tipo de prueba es más adecuada para detectar regresiones de rendimiento bajo carga?',
            ['Unit test', 'Load/performance test', 'Smoke test'],
            1),
        _QuizQuestion(
            '¿Qué técnica suele ayudar a reducir el coste de ejecutar tests de integración en CI?',
            [
              'Paralelizar suites, usar caches de dependencias y desacoplar pruebas pesadas en jobs separados',
              'Ejecutarlos siempre en la máquina del desarrollador',
              'Eliminar tests lentos sin reemplazarlos'
            ],
            0),
        _QuizQuestion(
            '¿Qué es contract testing (pruebas de contrato) entre servicios?',
            [
              'Verificar que el proveedor y consumidor acuerdan la forma de las peticiones/respuestas para evitar rupturas',
              'Una forma de medir latencia',
              'Una técnica para encriptar APIs'
            ],
            0),
      ];

  List<_QuizQuestion> _qsFor59() => [
        _QuizQuestion(
            '¿Cuál es la ventaja principal de usar contenedores (Docker) en deployments?',
            [
              'Consistencia del entorno entre máquinas y facilidad para despliegues reproducibles',
              'Aumentar el tamaño del binario de la app',
              'Reemplazar la necesidad de orquestadores'
            ],
            0),
        _QuizQuestion(
            '¿Qué práctica es importante para manejar secretos en pipelines CI/CD?',
            [
              'Hardcodear secretos en el repositorio para fácil acceso',
              'Usar secret stores / variables protegidas y permisos mínimos',
              'Enviar secretos por email al equipo'
            ],
            1),
        _QuizQuestion(
            '¿Qué es un health check en un servicio desplegado?',
            [
              'Una verificación periódica que indica si una instancia está sana y puede recibir tráfico',
              'Una copia de seguridad automática',
              'Un log de auditoría'
            ],
            0),
        _QuizQuestion(
            '¿Qué estrategia permite despliegues con mínimo downtime y la posibilidad de revertir rápidamente?',
            [
              'Blue-green o canary deployments',
              'Deploy directo en main',
              'Manual FTP upload'
            ],
            0),
        _QuizQuestion(
            '¿Por qué usar pipelines CI para ejecutar tests antes de mergear? ',
            [
              'Detectar errores temprano, automatizar builds y evitar romper la rama principal',
              'Para aumentar el tiempo de entrega sin beneficios',
              'Para delegar responsabilidad al ops'
            ],
            0),
        _QuizQuestion(
            '¿Qué es IaC (Infrastructure as Code)?',
            [
              'Describir y versionar infraestructura mediante código (ej. Terraform, CloudFormation)',
              'Una técnica para codificar UIs',
              'Una herramienta para generar documentación'
            ],
            0),
        _QuizQuestion(
            '¿Qué métrica es útil para identificar problemas de rendimiento en producción?',
            [
              'Tasa de commits',
              'Latency / p95 / error rate / throughput',
              'Número de tests unitarios'
            ],
            1),
        _QuizQuestion(
            '¿Qué ventaja ofrece usar orquestadores como Kubernetes? ',
            [
              'Gestión de despliegues, escalado automático, y auto-reparación de pods',
              'Eliminar la necesidad de redes',
              'Aumentar el tamaño de los contenedores'
            ],
            0),
        _QuizQuestion(
            '¿Qué práctica ayuda a la observabilidad de aplicaciones backend?',
            [
              'Logs estructurados, métricas y traces distribuidos',
              'Enviar todos los logs por email',
              'Eliminar logs para ahorrar espacio'
            ],
            0),
        _QuizQuestion(
            '¿Cuál es una forma segura de realizar rollbacks en un entorno productivo?',
            [
              'Tener artefactos versionados y usar estrategias como blue-green o canary para volver a la versión anterior',
              'Editar directamente el código en producción',
              'Borrar la base de datos y reinstalar'
            ],
            0),
      ];

  @override
  void initState() {
    super.initState();
    _qs = _buildQsForSubmodule(widget.submoduleKey);
  }

  int _index = 0;
  int? _selected;
  int _score = 0;

  void _submitAnswer() {
    if (_selected == null) return;
    if (_selected == _qs[_index].correct) _score++;
    // Update progress proportionally
    final progress = (_index + 1) / _qs.length;
    ProgressTracker.setSubmoduleProgress(widget.submoduleKey, progress);

    if (_index < _qs.length - 1) {
      setState(() {
        _index++;
        _selected = null;
      });
    } else {
      ProgressTracker.setSubmoduleProgress(widget.submoduleKey, 1.0);
      showDialog(
          context: context,
          builder: (_) => AlertDialog(
                title: const Text('Resultado'),
                content: Text('Has obtenido $_score de ${_qs.length}'),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).pop();
                      },
                      child: const Text('OK'))
                ],
              ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _qs[_index];
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Examen: ${widget.submoduleKey}'),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Pregunta ${_index + 1} de ${_qs.length}',
              style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 12),
          Text(q.q,
              style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...List.generate(q.options.length, (i) {
            return RadioListTile<int>(
              value: i,
              groupValue: _selected,
              onChanged: (v) => setState(() => _selected = v),
              title: Text(q.options[i],
                  style: const TextStyle(color: Colors.white70)),
            );
          }),
          const Spacer(),
          Row(children: [
            Expanded(
                child: ElevatedButton(
              onPressed: _selected == null ? null : _submitAnswer,
              child: const Text('Siguiente'),
            ))
          ])
        ]),
      ),
    );
  }
}
