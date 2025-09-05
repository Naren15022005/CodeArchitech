import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/business.dart';
import 'models/goal.dart';
import 'models/transaction.dart';
import 'screens/welcome_screen.dart';
import 'screens/tabs_navigator.dart';
import 'services/data_service.dart';
import 'services/lifecycle_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Optimizaciones de rendimiento
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  
  // Inicialización de Hive optimizada
  await _initializeHive();
  
  runApp(const MyApp());
}

Future<void> _initializeHive() async {
  await Hive.initFlutter();
  
  // Registrar adaptadores
  Hive.registerAdapter(BusinessAdapter());
  Hive.registerAdapter(GoalAdapter());
  Hive.registerAdapter(BusinessGoalAdapter());
  Hive.registerAdapter(TransactionAdapter());
  
  // Abrir boxes en paralelo para mayor velocidad
  await Future.wait([
    Hive.openBox<Business>('businesses'),
    Hive.openBox<Goal>('goals'),
    Hive.openBox<Transaction>('transactions'),
  ]);
  
  // Inicializar el servicio de datos
  await DataService.instance.init();
  
  // Inicializar el manager del ciclo de vida
  LifecycleManager.instance.initialize();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cosecha',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF0e0e1b),
        fontFamily: 'Inter',
        // Optimizaciones de rendimiento
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
        // Colores base para mejor rendimiento
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFB6A7FF),
          secondary: Color(0xFF51cf66),
          surface: Color(0xFF19182A),
          background: Color(0xFF0e0e1b),
        ),
      ),
      home: const AppNavigator(),
    );
  }
}

class AppNavigator extends StatefulWidget {
  const AppNavigator({Key? key}) : super(key: key);

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> 
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  bool _showWelcome = true;
  late AnimationController _transitionController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    
    _transitionController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _transitionController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _transitionController.dispose();
    
    // Guardar datos al cerrar la aplicación
    DataService.instance.dispose();
    LifecycleManager.instance.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    // Guardado adicional en el nivel principal de la app
    if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      DataService.instance.flushAllData();
    }
  }

  void _onWelcomeComplete() {
    _transitionController.forward().then((_) {
      setState(() {
        _showWelcome = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0e0e1b),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: _showWelcome 
            ? WelcomeScreen(
                key: const ValueKey('welcome'),
                onComplete: _onWelcomeComplete,
              )
            : const TabsNavigator(
                key: ValueKey('tabs'),
              ),
      ),
    );
  }
}
