# Plan de Acción y Estructura del Proyecto: App Gamificada de Programación

## 1. Entendimiento del Proyecto

El objetivo es construir una aplicación multiplataforma (Flutter) que enseñe programación y ingeniería de software a través de una experiencia gamificada. El sistema se divide en varios componentes clave:

-   **Contenido Pedagógico:** Un currículum estructurado en "Mundos" y "Misiones", con retos de distintos tipos (MCQ, Coding, Proyectos). Este contenido es el corazón de la app y se gestionará de forma independiente (en formato YAML/JSON).
-   **Aplicación Cliente (Flutter):** La interfaz principal para el usuario. Permitirá navegar por las misiones, responder retos, ver su progreso (XP, nivel, skills) y recibir feedback.
-   **Backend Autoritativo (Laravel/PHP):** Gestionará la lógica de negocio crítica: autenticación de usuarios, almacenamiento de progreso, evaluación de intentos y cálculo de XP. Es la única fuente de verdad para evitar trampas.
-   **Runner de Código (Sandbox):** Un servicio externo y seguro (como Judge0 o uno propio con Docker) que ejecuta y evalúa el código enviado por los usuarios, devolviendo los resultados de los tests al backend.

La arquitectura es modular, lo que nos permite desarrollar y mantener cada parte de forma independiente.

## 2. Propuesta de Estructura de Carpetas

Para organizar el proyecto de manera clara y escalable, propongo la siguiente estructura de directorios en la raíz del repositorio:

```
/
|-- README.md                 # El README original con la visión detallada.
|-- PROJECT_PLAN.md           # Este archivo, con el plan de acción.
|
|-- content/                  # Catálogo de misiones y retos en formato YAML/JSON.
|   |-- worlds/               # Definición de los mundos y sus misiones.
|   |-- challenges/           # Retos detallados, uno por archivo.
|
|-- flutter_app/              # El proyecto cliente desarrollado en Flutter.
|   |-- lib/
|   |   |-- models/           # Clases de datos (User, Challenge, Attempt).
|   |   |-- services/         # Lógica para consumir la API del backend.
|   |   |-- screens/          # Pantallas de la aplicación (Dashboard, Retos, Perfil).
|   |   |-- widgets/          # Componentes de UI reutilizables.
|   |-- assets/               # Recursos estáticos como imágenes o fuentes.
|
|-- backend/                  # El proyecto backend en Laravel (o Node.js).
|   |-- app/
|   |-- database/
|   |-- routes/
|
|-- runner/                   # Configuración para el sandbox de ejecución de código.
|   |-- Dockerfile
|
|-- docs/                     # Documentación adicional (diseño, decisiones de arquitectura).
```

Esta estructura separa claramente cada componente del sistema, facilitando el desarrollo en paralelo y el mantenimiento a largo plazo.

## 3. Propuesta de Pasos a Seguir (Foco en Flutter)

Para empezar a materializar el proyecto de forma tangible, propongo las siguientes acciones inmediatas, centradas en lo que podemos construir y ver funcionar rápidamente:

1.  **Crear la Estructura de Carpetas:** Implementaré la estructura de directorios descrita arriba para organizar el workspace.
2.  **Inicializar el Proyecto Flutter:** Crearé una nueva aplicación Flutter dentro de la carpeta `flutter_app/`.
3.  **Poblar el Catálogo de Contenido:** Crearé los archivos YAML/JSON para los 12 retos ya definidos y los colocaré en la carpeta `content/challenges/`. Esto nos dará el material necesario para empezar a construir la UI.
4.  **Definir los Modelos de Datos en Dart:** Dentro de `flutter_app/lib/models/`, crearé las clases `Challenge`, `User`, `Attempt`, etc. Estas clases nos permitirán manejar los datos de los retos y el usuario de forma estructurada en la app.
5.  **Construir las Primeras Pantallas (UI Mock):**
    *   **Pantalla de Misiones:** Una pantalla que lea los archivos de contenido (`content/`) y muestre la lista de misiones del "Mundo 0".
    *   **Runner de MCQ:** Una pantalla simple que pueda presentar un reto de tipo "Multiple Choice Question" (MCQ), capturar la respuesta del usuario y mostrar si fue correcta o no, usando los datos de los archivos locales.

Estos pasos nos darán un prototipo funcional de la parte cliente que podemos ver y probar, sin depender todavía del backend o del runner de código.

He creado este plan en un nuevo archivo `PROJECT_PLAN.md`. ¿Te parece bien esta hoja de ruta para comenzar? Si estás de acuerdo, procederé con el primer paso.
