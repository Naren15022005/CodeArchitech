// Archivo temporal autocontenido para el Módulo 2.11
// Incluye helpers locales para que compile sin depender de otras pantallas.

// ignore_for_file: unused_element

import 'package:flutter/material.dart';

// Helpers UI locales (versión simple)
Widget _sectionCard(String title, List<String> bullets) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFF1f1f1f),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFF333333)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        ...bullets.map((b) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(color: Colors.white70)),
                  Expanded(
                    child: Text(b,
                        style: const TextStyle(
                            color: Colors.white70, height: 1.35)),
                  ),
                ],
              ),
            )),
      ],
    ),
  );
}

Widget _codeExampleCard(String title, String code) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFF222222),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFF3a3a3a)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF2d2d2d),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF555555)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(code,
                style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12,
                    height: 1.35)),
          ),
        ),
      ],
    ),
  );
}

Widget _exampleCard({required List<Widget> children}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFF1f1f1f),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFF333333)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    ),
  );
}

List<Widget> _buildCuratedTheoryM2M11() {
  return [
    const Text(
      'Módulo 2.11 — Patrones de Diseño Iniciales',
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Color(0xFF00ff9d),
      ),
    ),
    const SizedBox(height: 8),
    const Text(
      'Los patrones de diseño son soluciones elegantes y reutilizables a problemas comunes en el desarrollo de software orientado a objetos. Son plantillas conceptuales que han sido refinadas y probadas a través de años de experiencia en la industria.',
      style: TextStyle(fontSize: 14, height: 1.45, color: Colors.white70),
    ),
    const SizedBox(height: 16),

    // Fundamentos teóricos
    _sectionCard('Fundamentos de los patrones de diseño', [
      'Son descripciones de objetos y clases que se comunican y se modifican para resolver un problema de diseño general en un contexto particular.',
      'No son código específico, sino estructuras conceptuales que pueden implementarse en cualquier lenguaje orientado a objetos.',
      'Establecen un vocabulario común para arquitectos de software y desarrolladores.',
      'Documentan decisiones de diseño exitosas en sistemas de software orientado a objetos.',
      'Facilitan la reutilización de arquitecturas de software exitosas.',
    ]),

    _sectionCard('Clasificación de patrones fundamentales', [
      'Patrones Creacionales: Se enfocan en el proceso de creación de objetos',
      'Patrones Estructurales: Se ocupan de la composición de clases y objetos',
      'Patrones de Comportamiento: Caracterizan las formas en que interactúan y reparten responsabilidades las clases u objetos',
      'En este módulo estudiaremos: Singleton (creacional), Factory Method (creacional), Strategy (comportamiento) y Observer (comportamiento)',
    ]),

    const SizedBox(height: 16),
    const Text('Patrón Singleton (Creacional)',
        style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
    const SizedBox(height: 6),

    _sectionCard('Definición y propósito del Singleton', [
      'Asegura que una clase tenga una única instancia y proporciona un punto de acceso global a dicha instancia.',
      'Controla el acceso a recursos compartidos, como una conexión a base de datos o un archivo.',
      'Es útil cuando exactamente un objeto es necesario para coordinar acciones a través del sistema.',
      'Proporciona un punto de acceso global, similar a una variable global, pero sin las desventajas de las variables globales.',
    ]),

    _sectionCard('Estructura del patrón Singleton', [
      'Constructor privado: Previene la instanciación directa desde otras clases',
      'Variable estática privada: Almacena la única instancia de la clase',
      'Método estático público: Controla el acceso a la instancia (getInstance o similar)',
      'Inicialización perezosa (lazy initialization): La instancia se crea solo cuando es necesaria',
    ]),

    _codeExampleCard(
        'Implementación básica de Singleton', '''class DatabaseConnection {
  // Variable estática que almacena la única instancia
  static DatabaseConnection? _instance;
  
  // Variables de configuración
  String _host = "";
  int _port = 0;
  bool _isConnected = false;
  
  // Constructor privado
  DatabaseConnection._internal();
  
  // Método estático para obtener la instancia (punto de acceso global)
  static DatabaseConnection getInstance() {
    // Inicialización perezosa
    _instance ??= DatabaseConnection._internal();
    return _instance!;
  }
  
  // Métodos de negocio
  void connect(String host, int port) {
    _host = host;
    _port = port;
    _isConnected = true;
    print("Conectado a \$host:\$port");
  }
  
  void disconnect() {
    _isConnected = false;
    print("Desconectado de la base de datos");
  }
  
  bool get isConnected => _isConnected;
  String get connectionInfo => "\$_host:\$_port";
}'''),

    _exampleCard(children: [
      const Text('Ejercicio práctico: Uso del Singleton',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
      const SizedBox(height: 6),
      const Text(
        'Escribe código que demuestre que DatabaseConnection es realmente un singleton:',
        style: TextStyle(fontSize: 13, color: Colors.white70),
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF2d2d2d),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0x000ff555)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('// Completa este código:',
                style: TextStyle(color: Colors.greenAccent, fontSize: 12)),
            Text('var conn1 = DatabaseConnection.____();',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('var conn2 = DatabaseConnection.____();',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('print(conn1 == conn2); // ¿true o false?',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
          ],
        ),
      ),
    ]),

    _sectionCard('Ventajas y desventajas del Singleton', [
      'Ventajas: Control estricto sobre variables globales, inicialización perezosa, interfaz refinada para funcionalidad global',
      'Desventajas: Dificulta las pruebas unitarias, puede ocultar dependencias, viola el principio de responsabilidad única',
      'Consideración: Usar con moderación, solo cuando realmente necesites una instancia única',
    ]),

    const SizedBox(height: 16),
    const Text('Patrón Factory Method (Creacional)',
        style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
    const SizedBox(height: 6),

    _sectionCard('Definición y propósito del Factory Method', [
      'Define una interfaz para crear un objeto, pero permite a las subclases alterar el tipo de objetos que se crearán.',
      'Delega la responsabilidad de instanciación a las subclases.',
      'Proporciona hooks para subclases para proporcionar una versión extendida de un objeto.',
      'Elimina la necesidad de vincular clases específicas de aplicación en el código.',
    ]),

    _sectionCard('Estructura del Factory Method', [
      'Creator (Creador): Clase abstracta que declara el factory method',
      'ConcreteCreator: Implementa el factory method para retornar una instancia de ConcreteProduct',
      'Product: Define la interfaz de objetos que el factory method crea',
      'ConcreteProduct: Implementa la interfaz Product',
    ]),

    _codeExampleCard(
        'Implementación del Factory Method', '''// Producto abstracto
abstract class Transport {
  void deliver();
  String getType();
}

// Productos concretos
class Truck extends Transport {
  @override
  void deliver() {
    print("Entrega por tierra en una caja");
  }
  
  @override
  String getType() => "Camión";
}

class Ship extends Transport {
  @override
  void deliver() {
    print("Entrega por mar en un contenedor");
  }
  
  @override
  String getType() => "Barco";
}

class Drone extends Transport {
  @override
  void deliver() {
    print("Entrega por aire en paquete pequeño");
  }
  
  @override
  String getType() => "Drone";
}

// Creador abstracto
abstract class Logistics {
  // Factory Method
  Transport createTransport();
  
  // Método de negocio que usa el factory method
  void planDelivery() {
    Transport transport = createTransport();
    print("Planificando entrega con: \${transport.getType()}");
    transport.deliver();
  }
}

// Creadores concretos
class RoadLogistics extends Logistics {
  @override
  Transport createTransport() => Truck();
}

class SeaLogistics extends Logistics {
  @override
  Transport createTransport() => Ship();
}

class AirLogistics extends Logistics {
  @override
  Transport createTransport() => Drone();
}'''),

    _exampleCard(children: [
      const Text('Ejercicio práctico: Implementando Factory Method',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
      const SizedBox(height: 6),
      const Text(
        'Crea una clase LogisticsManager que use el patrón Factory Method:',
        style: TextStyle(fontSize: 13, color: Colors.white70),
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF2d2d2d),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0x000ff555)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('// Completa esta implementación:',
                style: TextStyle(color: Colors.greenAccent, fontSize: 12)),
            Text('class LogisticsManager {',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('  static Logistics createLogistics(String type) {',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('    switch(type) {',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('      case "road": return ____;',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('      case "sea": return ____;',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('      case "air": return ____;',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('    }',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('  }',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('}',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
          ],
        ),
      ),
    ]),

    _sectionCard('Aplicaciones del Factory Method', [
      'Cuando una clase no puede anticipar la clase de objetos que debe crear',
      'Cuando una clase quiere que sus subclases especifiquen los objetos que crea',
      'Cuando las clases delegan responsabilidad a una de varias subclases auxiliares',
      'Para localizar el conocimiento de qué subclase es la que se crea',
    ]),

    const SizedBox(height: 16),
    const Text('Patrón Strategy (Comportamiento)',
        style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
    const SizedBox(height: 6),

    _sectionCard('Definición y propósito del Strategy', [
      'Define una familia de algoritmos, encapsula cada uno de ellos y los hace intercambiables.',
      'Permite que el algoritmo varíe independientemente de los clientes que lo usan.',
      'Elimina declaraciones condicionales complejas moviendo comportamientos relacionados a su propia jerarquía de clases.',
      'Hace el código más flexible y fácil de mantener al separar algoritmos de su uso.',
    ]),

    _sectionCard('Estructura del patrón Strategy', [
      'Strategy: Interfaz común para todas las estrategias concretas',
      'ConcreteStrategy: Implementa el algoritmo usando la interfaz Strategy',
      'Context: Mantiene una referencia a un objeto Strategy y puede definir una interfaz que permita a Strategy acceder a sus datos',
    ]),

    _codeExampleCard(
        'Implementación del patrón Strategy', '''// Estrategia abstracta
abstract class PaymentStrategy {
  void pay(double amount);
  bool validatePaymentDetails();
}

// Estrategias concretas
class CreditCardPayment implements PaymentStrategy {
  String _cardNumber;
  String _cvv;
  String _expiryDate;
  
  CreditCardPayment(this._cardNumber, this._cvv, this._expiryDate);
  
  @override
  bool validatePaymentDetails() {
    // Validación de tarjeta de crédito
    return _cardNumber.length == 16 && _cvv.length == 3;
  }
  
  @override
  void pay(double amount) {
    if (validatePaymentDetails()) {
      print("Pagando \$amount con tarjeta de crédito ****\${_cardNumber.substring(12)}");
    } else {
      print("Detalles de tarjeta inválidos");
    }
  }
}

class PayPalPayment implements PaymentStrategy {
  String _email;
  String _password;
  
  PayPalPayment(this._email, this._password);
  
  @override
  bool validatePaymentDetails() {
    return _email.contains("@") && _password.length > 6;
  }
  
  @override
  void pay(double amount) {
    if (validatePaymentDetails()) {
      print("Pagando \$amount via PayPal: \$_email");
    } else {
      print("Credenciales de PayPal inválidas");
    }
  }
}

class BankTransferPayment implements PaymentStrategy {
  String _accountNumber;
  String _routingNumber;
  
  BankTransferPayment(this._accountNumber, this._routingNumber);
  
  @override
  bool validatePaymentDetails() {
    return _accountNumber.length >= 8 && _routingNumber.length == 9;
  }
  
  @override
  void pay(double amount) {
    if (validatePaymentDetails()) {
      print("Transfiriendo \$amount a cuenta ****\${_accountNumber.substring(_accountNumber.length-4)}");
    } else {
      print("Detalles bancarios inválidos");
    }
  }
}

// Contexto
class ShoppingCart {
  PaymentStrategy? _paymentStrategy;
  List<String> _items = [];
  
  void addItem(String item) {
    _items.add(item);
  }
  
  void setPaymentStrategy(PaymentStrategy strategy) {
    _paymentStrategy = strategy;
  }
  
  void checkout(double totalAmount) {
    if (_paymentStrategy == null) {
      print("Por favor selecciona un método de pago");
      return;
    }
    
    print("Items en carrito: \$_items");
    print("Total: \$totalAmount");
    _paymentStrategy!.pay(totalAmount);
  }
}'''),

    _exampleCard(children: [
      const Text('Ejercicio práctico: Aplicando Strategy',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
      const SizedBox(height: 6),
      const Text(
        'Implementa una estrategia de descuento usando el patrón Strategy:',
        style: TextStyle(fontSize: 13, color: Colors.white70),
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF2d2d2d),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0x000ff555)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('// Completa esta implementación:',
                style: TextStyle(color: Colors.greenAccent, fontSize: 12)),
            Text('abstract class DiscountStrategy {',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('  double applyDiscount(double price);',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('}',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('class StudentDiscount implements DiscountStrategy {',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('  double applyDiscount(double price) {',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('    return price * ____; // 20% descuento',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('  }',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('}',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
          ],
        ),
      ),
    ]),

    const SizedBox(height: 16),
    const Text('Patrón Observer (Comportamiento)',
        style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
    const SizedBox(height: 6),

    _sectionCard('Definición y propósito del Observer', [
      'Define una dependencia uno-a-muchos entre objetos de manera que cuando un objeto cambia estado, todos sus dependientes son notificados y actualizados automáticamente.',
      'Permite el acoplamiento débil entre el sujeto y sus observadores.',
      'Soporta el principio abierto/cerrado: se pueden agregar nuevos observadores sin modificar el sujeto.',
      'Facilita la comunicación broadcast entre objetos.',
    ]),

    _sectionCard('Estructura del patrón Observer', [
      'Subject (Sujeto): Conoce a sus observadores y proporciona interfaz para agregar/quitar observadores',
      'Observer (Observador): Define interfaz para objetos que deben ser notificados de cambios en el sujeto',
      'ConcreteSubject: Almacena estado de interés para ConcreteObserver y envía notificaciones',
      'ConcreteObserver: Mantiene referencia a ConcreteSubject e implementa interfaz Observer',
    ]),

    _codeExampleCard(
        'Implementación del patrón Observer', '''// Observador abstracto
abstract class Observer {
  void update(String event, dynamic data);
}

// Sujeto observable
abstract class Subject {
  List<Observer> _observers = [];
  
  void addObserver(Observer observer) {
    _observers.add(observer);
  }
  
  void removeObserver(Observer observer) {
    _observers.remove(observer);
  }
  
  void notifyObservers(String event, dynamic data) {
    for (Observer observer in _observers) {
      observer.update(event, data);
    }
  }
}

// Sujeto concreto
class NewsAgency extends Subject {
  String _latestNews = "";
  
  void setNews(String news) {
    _latestNews = news;
    notifyObservers("news_update", news);
  }
  
  String get latestNews => _latestNews;
}

// Observadores concretos
class NewsChannel implements Observer {
  String _channelName;
  String _currentNews = "";
  
  NewsChannel(this._channelName);
  
  @override
  void update(String event, dynamic data) {
    if (event == "news_update") {
      _currentNews = data;
      broadcast();
    }
  }
  
  void broadcast() {
    print("[\$_channelName] Transmitiendo: \$_currentNews");
  }
}

class Newspaper implements Observer {
  String _newspaperName;
  List<String> _articles = [];
  
  Newspaper(this._newspaperName);
  
  @override
  void update(String event, dynamic data) {
    if (event == "news_update") {
      _articles.add(data);
      print("[\$_newspaperName] Artículo agregado: \$data");
    }
  }
  
  void printEdition() {
    print("[\$_newspaperName] Edición actual:");
    for (int i = 0; i < _articles.length; i++) {
      print("  \${i+1}. \${_articles[i]}");
    }
  }
}

class NewsWebsite implements Observer {
  String _websiteName;
  String _latestArticle = "";
  
  NewsWebsite(this._websiteName);
  
  @override
  void update(String event, dynamic data) {
    if (event == "news_update") {
      _latestArticle = data;
      updateWebsite();
    }
  }
  
  void updateWebsite() {
    print("[\$_websiteName] Sitio web actualizado con: \$_latestArticle");
  }
}'''),

    _exampleCard(children: [
      const Text('Ejercicio práctico: Sistema de notificaciones',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
      const SizedBox(height: 6),
      const Text(
        'Completa el código para demostrar el patrón Observer en acción:',
        style: TextStyle(fontSize: 13, color: Colors.white70),
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF2d2d2d),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0x000ff555)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('// Completa este ejemplo:',
                style: TextStyle(color: Colors.greenAccent, fontSize: 12)),
            Text('NewsAgency agency = NewsAgency();',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('NewsChannel cnn = NewsChannel("____");',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('Newspaper times = Newspaper("____");',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('agency.____(cnn);',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('agency.____(times);',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
            Text('agency.setNews("Breaking: Nueva tecnología desarrollada");',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                    fontSize: 12)),
          ],
        ),
      ),
    ]),

    const SizedBox(height: 16),
    const Text('Aplicaciones en proyectos pequeños',
        style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
    const SizedBox(height: 6),

    _sectionCard('Proyecto integrador: Sistema de gestión de biblioteca', [
      'Singleton: Gestión única de la configuración de la biblioteca',
      'Factory Method: Creación de diferentes tipos de materiales (libros, revistas, DVDs)',
      'Strategy: Diferentes algoritmos de cálculo de multas por retraso',
      'Observer: Notificación automática cuando se vence el préstamo de un material',
    ]),

    _codeExampleCard('Ejemplo integrado: Sistema de biblioteca',
        '''// Configuración Singleton
class LibraryConfig {
  static LibraryConfig? _instance;
  Map<String, dynamic> _settings = {};
  
  LibraryConfig._internal();
  static LibraryConfig get instance => _instance ??= LibraryConfig._internal();
  
  void setSetting(String key, dynamic value) => _settings[key] = value;
  dynamic getSetting(String key) => _settings[key];
}

// Factory Method para materiales
abstract class LibraryMaterial {
  String title;
  String id;
  bool isAvailable;
  
  LibraryMaterial(this.title, this.id) : isAvailable = true;
  
  void borrow();
  void returnMaterial();
  int getDaysAllowed();
}

class Book extends LibraryMaterial {
  String author;
  
  Book(String title, String id, this.author) : super(title, id);
  
  @override
  void borrow() => isAvailable = false;
  
  @override
  void returnMaterial() => isAvailable = true;
  
  @override
  int getDaysAllowed() => 14; // 2 semanas
}

class MaterialFactory {
  static LibraryMaterial createMaterial(String type, String title, String id, [String? extra]) {
    switch (type.toLowerCase()) {
      case 'book':
        return Book(title, id, extra ?? 'Unknown Author');
      case 'magazine':
        return Magazine(title, id, extra ?? 'Unknown Publisher');
      default:
        throw Exception('Tipo de material no soportado');
    }
  }
}

// Strategy para cálculo de multas
abstract class FineCalculationStrategy {
  double calculateFine(int daysOverdue, double dailyFine);
}

class StandardFine implements FineCalculationStrategy {
  @override
  double calculateFine(int daysOverdue, double dailyFine) {
    return daysOverdue * dailyFine;
  }
}

class ProgressiveFine implements FineCalculationStrategy {
  @override
  double calculateFine(int daysOverdue, double dailyFine) {
    double total = 0;
    for (int i = 1; i <= daysOverdue; i++) {
      // Multa incrementa 10% cada día
      total += dailyFine * (1 + (i * 0.1));
    }
    return total;
  }
}

// Observer para notificaciones
class LoanManager extends Subject {
  void processOverdueLoan(String borrowerId, String materialId, int daysOverdue) {
    notifyObservers("loan_overdue", {
      'borrowerId': borrowerId,
      'materialId': materialId,
      'daysOverdue': daysOverdue
    });
  }
}

class EmailNotifier implements Observer {
  @override
  void update(String event, dynamic data) {
    if (event == "loan_overdue") {
      print("Email enviado al usuario \${data['borrowerId']}: Material \${data['materialId']} vencido por \${data['daysOverdue']} días");
    }
  }
}'''),

    _sectionCard('Beneficios de la aplicación integrada', [
      'Código modular y mantenible gracias a la separación de responsabilidades',
      'Fácil extensión del sistema sin modificar código existente',
      'Comunicación eficiente entre componentes mediante Observer',
      'Flexibilidad en algoritmos de negocio mediante Strategy',
      'Control centralizado de configuración con Singleton',
      'Creación consistente de objetos con Factory Method',
    ]),

    _sectionCard('Consideraciones para proyectos pequeños', [
      'No sobreengiñar: Solo usar patrones cuando realmente aporten valor',
      'Preferir simplicidad sobre complejidad innecesaria',
      'Considerar el tamaño del equipo y la mantenibilidad a largo plazo',
      'Evaluar si el patrón resuelve un problema real o solo añade complejidad',
      'Documentar claramente por qué se eligió cada patrón',
    ]),

    _exampleCard(children: [
      const Text('Principio fundamental para aplicar patrones',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
      const SizedBox(height: 6),
      const Text(
        'Los patrones de diseño son herramientas para resolver problemas específicos. Su uso debe estar justificado por la necesidad real de flexibilidad, mantenibilidad o extensibilidad. En proyectos pequeños, la simplicidad a menudo es más valiosa que la aplicación de patrones complejos.',
        style: TextStyle(
          fontSize: 13,
          height: 1.4,
          color: Colors.white70,
          fontStyle: FontStyle.italic,
        ),
      ),
    ]),
  ];
}

// Clase local para que el quiz compile en este archivo
class _QuizQuestion {
  final String text;
  final List<String> options;
  final int correctIndex;
  const _QuizQuestion({
    required this.text,
    required this.options,
    required this.correctIndex,
  });
}

// Quiz local (solo para referencia en este archivo temporal)
List<_QuizQuestion> _buildCuratedQuizM2M11() {
  return [
    const _QuizQuestion(
      text: '¿Cuál es el propósito principal del patrón Singleton?',
      options: [
        'Garantizar que una clase tenga una sola instancia y proporcionar acceso global',
        'Crear múltiples objetos del mismo tipo',
        'Observar cambios en objetos',
        'Encapsular algoritmos intercambiables'
      ],
      correctIndex: 0,
    ),
    const _QuizQuestion(
      text:
          'En la implementación de Singleton, ¿qué método se usa para obtener la instancia?',
      options: [
        'new DatabaseConnection()',
        'DatabaseConnection.getInstance()',
        'DatabaseConnection.create()',
        'DatabaseConnection.build()'
      ],
      correctIndex: 1,
    ),
    const _QuizQuestion(
      text: 'En el ejercicio del Singleton, conn1 == conn2 retorna:',
      options: [
        'false, son objetos diferentes',
        'true, es la misma instancia',
        'error de compilación',
        'depende de la implementación'
      ],
      correctIndex: 1,
    ),
    const _QuizQuestion(
      text:
          'En el Factory Method de transportes, ¿qué clase implementa createTransport() para crear un Truck?',
      options: ['Transport', 'Truck', 'RoadLogistics', 'Logistics'],
      correctIndex: 2,
    ),
    const _QuizQuestion(
      text:
          'En el ejercicio de LogisticsManager, case "road": return ____ debería completarse con:',
      options: [
        'new RoadLogistics()',
        'RoadLogistics()',
        'Truck()',
        'Transport()'
      ],
      correctIndex: 1,
    ),
    const _QuizQuestion(
      text:
          'En el patrón Strategy para pagos, ¿qué clase representa el contexto?',
      options: [
        'PaymentStrategy',
        'CreditCardPayment',
        'ShoppingCart',
        'PayPalPayment'
      ],
      correctIndex: 2,
    ),
    const _QuizQuestion(
      text:
          'En el ejercicio de DiscountStrategy, return price * ____ para 20% descuento sería:',
      options: ['0.20', '0.80', '1.20', '20'],
      correctIndex: 1,
    ),
    const _QuizQuestion(
      text:
          'En el patrón Observer, ¿qué método llama el sujeto para informar cambios?',
      options: ['update()', 'addObserver()', 'notifyObservers()', 'setNews()'],
      correctIndex: 2,
    ),
    const _QuizQuestion(
      text:
          'En el ejercicio del Observer, agency.____(cnn) debería completarse con:',
      options: ['notify', 'update', 'addObserver', 'setChannel'],
      correctIndex: 2,
    ),
    const _QuizQuestion(
      text: 'NewsChannel cnn = NewsChannel("____") podría completarse con:',
      options: ['CNN News', 'Observer', 'Channel', 'News'],
      correctIndex: 0,
    ),
    const _QuizQuestion(
      text:
          'En el sistema de biblioteca integrado, ¿qué patrón se usa para calcular multas?',
      options: ['Singleton', 'Factory Method', 'Strategy', 'Observer'],
      correctIndex: 2,
    ),
    const _QuizQuestion(
      text:
          '¿Cuál es una consideración importante al aplicar patrones en proyectos pequeños?',
      options: [
        'Siempre usar todos los patrones disponibles',
        'Solo usar patrones cuando realmente aporten valor',
        'Evitar completamente los patrones',
        'Usar solo patrones complejos'
      ],
      correctIndex: 1,
    ),
    const _QuizQuestion(
      text:
          'En el código de Factory Method para materiales, ¿qué excepción se lanza para tipos no soportados?',
      options: [
        'NullPointerException',
        'IllegalArgumentException',
        'Exception("Tipo de material no soportado")',
        'RuntimeError'
      ],
      correctIndex: 2,
    ),
    const _QuizQuestion(
      text:
          'En la implementación de Strategy para multas progresivas, ¿cómo incrementa la multa cada día?',
      options: [
        'Se mantiene constante',
        'Se duplica',
        'Incrementa 10% cada día',
        'Se reduce progresivamente'
      ],
      correctIndex: 2,
    ),
    const _QuizQuestion(
      text:
          '¿Qué principio fundamental se menciona para aplicar patrones de diseño?',
      options: [
        'Usar patrones siempre que sea posible',
        'Evitar patrones en proyectos pequeños',
        'Usar patrones solo cuando resuelvan problemas específicos',
        'Aplicar todos los patrones creacionales'
      ],
      correctIndex: 2,
    ),
  ];
}
