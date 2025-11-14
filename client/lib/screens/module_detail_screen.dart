import 'package:flutter/material.dart';
import 'test_screen.dart';
import 'test_screen_algoritmos_ordenamiento.dart';
import 'test_screen_algoritmos_busqueda.dart';
import 'test_screen_estructuras_datos.dart';
import 'test_screen_listas_pilas_colas.dart';
import 'test_screen_algoritmos_recursivos.dart';
import 'test_screen_arboles.dart';
import 'test_screen_grafos.dart';
import 'test_screen_matrices_vectores.dart';
import 'test_screen_conjuntos_mapas.dart';
import 'test_screen_algoritmos_matrices.dart';
import 'test_screen_probabilidad.dart';
import 'test_screen_world5_backend.dart';

class ModuleDetailScreen extends StatefulWidget {
  final String moduleId;
  final String title;
  final int xp;
  final String intro;
  final List<String>? topics;

  const ModuleDetailScreen({
    super.key,
    required this.moduleId,
    required this.title,
    required this.xp,
    required this.intro,
    this.topics,
  });

  @override
  State<ModuleDetailScreen> createState() => _ModuleDetailScreenState();
}

class _ModuleDetailScreenState extends State<ModuleDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final testScreen = _getTestScreen();
      if (testScreen != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => testScreen),
        );
      }
    });
  }

  Widget? _getTestScreen() {
    switch (widget.moduleId) {
      case 'module3_1':
        return TestAlgoritmosOrdenamientoScreen();
      case 'module3_2':
        return TestAlgoritmosBusquedaScreen();
      case 'module3_3':
        return TestEstructurasDatosExam();
      case 'module3_4':
        return TestListasPilasColasExam();
      case 'module3_5':
        return TestAlgoritmosRecursivosScreen();
      case 'module3_6':
        return TestArbolesExam();
      case 'module3_7':
        return TestScreenGrafos();
      case 'module3_8':
        return TestScreenMatricesVectores();
      case 'module3_9':
        return TestConjuntosMapasExam();
      case 'module3_10':
        return TestAlgoritmosMatricesScreen();
      case 'module3_11':
        return TestScreenProbabilidad();
      case 'module5_1':
        return TestScreenWorld5Backend();
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF00ff9d),
        ),
      ),
    );
  }
}
