
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'dart:async';

class WelcomeScreen extends StatefulWidget {
  final VoidCallback onComplete;
  
  const WelcomeScreen({super.key, required this.onComplete});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnimation;
  int percent = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500), // Reducido de 2000ms
    );
    _progressAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic)
    )..addListener(() {
        setState(() {
          percent = (_progressAnimation.value * 100).round();
        });
      });
    
    // Inicializar la app mientras se muestra el splash
    _initializeApp();
    _controller.forward();
  }

  Future<void> _initializeApp() async {
    // Simular inicialización de la app (reducido significativamente)
    await Future.delayed(const Duration(milliseconds: 800)); // Reducido de tiempo total
    
    if (mounted) {
      widget.onComplete();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0e0e1b),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0e0e1b),
              Color(0xFF19182A),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo/Icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFF51cf66),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF51cf66).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Icon(
                    FeatherIcons.trendingUp,
                    color: Color(0xFF232140),
                    size: 60,
                  ),
                ),
                const SizedBox(height: 40),
                // Título principal
                const Text(
                  'Cosecha',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 16),
                // Subtítulo
                const Text(
                  'Haz crecer tus negocios',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFFB6A7FF),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Gestiona, analiza y crece',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF5EDB89),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 60),
                // Barra de progreso mejorada
                Container(
                  width: 280,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF232140),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF51cf66).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF19182A),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        AnimatedBuilder(
                          animation: _progressAnimation,
                          builder: (context, child) {
                            return FractionallySizedBox(
                              widthFactor: _progressAnimation.value,
                              child: Container(
                                height: 12,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF51cf66),
                                      Color(0xFF5EDB89),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF51cf66).withOpacity(0.4),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Porcentaje
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$percent%',
                      style: const TextStyle(
                        fontSize: 24,
                        color: Color(0xFF51cf66),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Preparando...',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFB6A7FF),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 80),
                // Elementos decorativos
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildFeatureIcon(FeatherIcons.briefcase, 'Negocios'),
                    const SizedBox(width: 40),
                    _buildFeatureIcon(FeatherIcons.target, 'Metas'),
                    const SizedBox(width: 40),
                    _buildFeatureIcon(FeatherIcons.barChart2, 'Analytics'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF232140),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFFB6A7FF).withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            color: const Color(0xFFB6A7FF),
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF5EDB89),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
