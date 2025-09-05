import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'dashboard_screen.dart';
import 'businesses_screen.dart';
import 'goals_screen.dart';

class TabsNavigator extends StatefulWidget {
  const TabsNavigator({Key? key}) : super(key: key);

  @override
  State<TabsNavigator> createState() => _TabsNavigatorState();
}

class _TabsNavigatorState extends State<TabsNavigator> {
  int _selectedIndex = 0;
  late PageController _pageController;
  
  // GlobalKeys para cada navegador de pestaña
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_selectedIndex == index) {
      // Si toca la misma pestaña, volver al root de esa pestaña
      _navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
    } else {
      setState(() {
        _selectedIndex = index;
      });
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 200), // Reducido para mayor fluidez
        curve: Curves.easeOutCubic, // Curva más suave
      );
    }
  }

  // Manejar el botón de retroceso del sistema
  Future<bool> _onWillPop() async {
    final isFirstRouteInCurrentTab = !await _navigatorKeys[_selectedIndex].currentState!.maybePop();
    
    if (isFirstRouteInCurrentTab) {
      // Si estamos en la ruta raíz de la pestaña actual
      if (_selectedIndex != 0) {
        // Si no estamos en Dashboard, ir a Dashboard
        _onItemTapped(0);
        return false;
      }
    }
    
    return isFirstRouteInCurrentTab;
  }

  Widget _buildNavigator(int index) {
    return Navigator(
      key: _navigatorKeys[index],
      onGenerateRoute: (routeSettings) {
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            switch (index) {
              case 0:
                return DashboardScreen(onNavigateToTab: (tabIndex) => _onItemTapped(tabIndex));
              case 1:
                return const BusinessesScreen();
              case 2:
                return const GoalsScreen();
              default:
                return DashboardScreen(onNavigateToTab: (tabIndex) => _onItemTapped(tabIndex));
            }
          },
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 150),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(), // Deshabilitar swipe
          children: [
            _buildNavigator(0),
            _buildNavigator(1),
            _buildNavigator(2),
          ],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF19182A),
            border: Border(
              top: BorderSide(color: const Color(0xFF232140), width: 1),
            ),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            selectedItemColor: const Color(0xFFB6A7FF),
            unselectedItemColor: const Color(0xFFaaaaaa),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 11),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(FeatherIcons.grid, size: 22),
                activeIcon: Icon(FeatherIcons.grid, size: 24),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(FeatherIcons.briefcase, size: 22),
                activeIcon: Icon(FeatherIcons.briefcase, size: 24),
                label: 'Negocios',
              ),
              BottomNavigationBarItem(
                icon: Icon(FeatherIcons.target, size: 22),
                activeIcon: Icon(FeatherIcons.target, size: 24),
                label: 'Metas',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
