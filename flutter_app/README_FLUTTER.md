# 🌱 Cosecha - Flutter Business Management App

[![Flutter](https://img.shields.io/badge/Flutter-3.35.3-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.9.2-blue.svg)](https://dart.dev/)
[![Hive](https://img.shields.io/badge/Hive-2.2.3-orange.svg)](https://pub.dev/packages/hive)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

> **Aplicación móvil completa para la gestión financiera de negocios desarrollada en Flutter**

## 📱 Descripción

Cosecha es una aplicación móvil diseñada para emprendedores y pequeños empresarios que necesitan gestionar múltiples negocios de manera eficiente. La app permite el seguimiento de transacciones, cálculo automático de métricas financieras, y un sistema inteligente de reinversión de capital.

## ✨ Características Principales

### 🏢 Gestión de Negocios
- ✅ Crear, editar y eliminar negocios
- ✅ Estados de negocio (Activo, Pausado, Finalizado)
- ✅ Categorización por tipos de negocio
- ✅ Tracking de tiempo por estado
- ✅ Paleta de colores personalizable

### 💰 Sistema Financiero Avanzado
- ✅ Gestión de transacciones (Ingresos/Egresos)
- ✅ Cálculo automático de métricas:
  - Total Invertido
  - Total Generado  
  - Capital Disponible
- ✅ Sistema de reinversión de capital
- ✅ Uso de fondos disponibles en nuevas transacciones
- ✅ Formateo de moneda colombiana (COP)

### 📊 Dashboard Inteligente
- ✅ Métricas financieras en tiempo real
- ✅ Vista de negocios activos
- ✅ Modal de reinversión clickeable
- ✅ Resumen de goals y objetivos

### 🎯 Sistema de Metas
- ✅ Creación de objetivos financieros
- ✅ Vinculación con múltiples negocios
- ✅ Tracking de progreso
- ✅ Visualización de cumplimiento

### 🎨 UX/UI Moderno
- ✅ Diseño Dark Mode elegante
- ✅ SnackBars personalizados con iconos
- ✅ Modales interactivos
- ✅ Validaciones con feedback visual
- ✅ Animaciones suaves
- ✅ Esquema de colores consistente

## 🛠️ Tecnologías

### Framework & Lenguaje
- **Flutter 3.35.3** - Framework multiplataforma
- **Dart 3.9.2** - Lenguaje de programación

### Persistencia & Estado
- **Hive 2.2.3** - Base de datos local NoSQL
- **DataService** - Capa de abstracción para datos
- **LifecycleManager** - Gestión del ciclo de vida

### UI & Componentes
- **flutter_feather_icons** - Iconografía consistente
- **intl** - Internacionalización y formateo
- **Material Design 3** - Sistema de diseño

### Arquitectura
- **Arquitectura Modular** - Separación clara de responsabilidades
- **Services Pattern** - Servicios centralizados
- **State Management** - StatefulWidget con setState
- **Repository Pattern** - Abstracción de datos

## 📁 Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada de la aplicación
├── models/                   # Modelos de datos (Hive)
│   ├── business.dart         # Modelo de negocio
│   ├── transaction.dart      # Modelo de transacciones
│   ├── goal.dart            # Modelo de metas
│   └── *.g.dart             # Archivos generados por Hive
├── screens/                  # Pantallas de la aplicación
│   ├── dashboard_screen.dart      # Dashboard principal
│   ├── businesses_screen.dart     # Lista de negocios
│   ├── business_detail_screen.dart # Detalle de negocio
│   ├── goals_screen.dart          # Gestión de metas
│   ├── tabs_navigator.dart        # Navegación por pestañas
│   └── welcome_screen.dart        # Pantalla de bienvenida
├── services/                 # Servicios de datos y lógica
│   ├── data_service.dart     # Servicio principal de datos
│   ├── lifecycle_manager.dart # Gestión del ciclo de vida
│   └── db_service.dart       # Servicio de base de datos
└── utils/                    # Utilidades y helpers
    ├── snackbar_helper.dart  # Helper para mensajes
    └── database_cleaner.dart # Utilidades de limpieza
```

## 🚀 Instalación y Configuración

### Prerrequisitos
- Flutter SDK 3.35.3 o superior
- Dart SDK 3.9.2 o superior
- Android Studio / VS Code
- Emulador Android o dispositivo físico

### Pasos de Instalación

1. **Clonar el repositorio**
```bash
git clone https://github.com/NarenAlfonso/alfonsito.git
cd alfonsito/flutter_app
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Generar archivos de Hive**
```bash
flutter packages pub run build_runner build
```

4. **Ejecutar la aplicación**
```bash
flutter run
```

## 📱 Funcionalidades Detalladas

### Dashboard Principal
- **Capital Total**: Clickeable para acceder a opciones de reinversión
- **Métricas en Tiempo Real**: Actualización automática de totales
- **Vista de Negocios**: Estados y progreso visual
- **Acceso Rápido**: Navegación fluida entre secciones

### Gestión de Transacciones
- **Tipos**: Ingresos (verde) y Egresos (rojo)
- **Validaciones**: Campos obligatorios y montos válidos
- **Capital Disponible**: Opción para usar fondos existentes
- **Feedback Visual**: Mensajes personalizados por tipo

### Sistema de Capital
- **Cálculo Automático**: `Total Generado - Total Invertido`
- **Transferencias**: Uso inteligente de capital disponible
- **Validaciones**: Límites basados en fondos reales
- **Tracking**: Histórico de movimientos de capital

### Estados de Negocio
- **Activo**: Negocio en funcionamiento (verde)
- **Pausado**: Temporalmente detenido (amarillo)  
- **Finalizado**: Completado exitosamente (azul)
- **Timestamps**: Registro automático de cambios

## 🎨 Sistema de Mensajes

### Tipos de SnackBars
- **✅ Éxito** (Verde): Acciones completadas exitosamente
- **❌ Error** (Rojo): Validaciones fallidas o errores
- **⚠️ Advertencia** (Amarillo): Límites o restricciones
- **ℹ️ Información** (Azul): Notificaciones generales
- **💜 Capital** (Púrpura): Operaciones con capital disponible
- **📊 Transacciones** (Verde/Rojo): Según tipo de transacción

### Características del Diseño
- **Comportamiento Flotante**: Elevación sobre contenido
- **Iconografía Consistente**: Iconos específicos por tipo
- **Botón de Cierre**: Control manual del usuario
- **Animaciones Suaves**: Transiciones nativas

## 🔧 Configuración Avanzada

### Formateo de Moneda
```dart
// Configuración para pesos colombianos
NumberFormat.currency(
  locale: 'es_CO',
  symbol: '\$',
  decimalDigits: 2
)
```

### Persistencia de Datos
```dart
// Inicialización de Hive
await Hive.initFlutter();
Hive.registerAdapter(BusinessAdapter());
Hive.registerAdapter(TransactionAdapter());
await Hive.openBox<Business>('businesses');
```

## 📊 Métricas y Análisis

### Cálculos Financieros
- **Total Invertido**: Suma de todos los egresos
- **Total Generado**: Suma de todos los ingresos  
- **Capital Disponible**: Diferencia entre generado e invertido
- **Exclusiones**: Transacciones de transferencia de capital

### Limpieza de Datos
- **Detección Automática**: Transacciones huérfanas
- **Limpieza Programada**: Eliminación de registros inconsistentes
- **Validación de Integridad**: Verificación de relaciones

## 🤝 Contribución

Las contribuciones son bienvenidas. Para contribuir:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add: AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 📞 Contacto

**Desarrollador**: NarenAlfonso  
**Repositorio**: [https://github.com/NarenAlfonso/alfonsito](https://github.com/NarenAlfonso/alfonsito)

## 🎯 Roadmap

### Próximas Funcionalidades
- [ ] Sistema de notificaciones push
- [ ] Backup en la nube
- [ ] Reportes avanzados
- [ ] Gráficos y estadísticas
- [ ] Modo multi-usuario
- [ ] Integración con APIs bancarias

---

**Desarrollado con ❤️ en Flutter por NarenAlfonso - Septiembre 2025**
