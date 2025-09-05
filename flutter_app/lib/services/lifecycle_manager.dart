import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'data_service.dart';

class LifecycleManager extends WidgetsBindingObserver {
  static LifecycleManager? _instance;
  static LifecycleManager get instance => _instance ??= LifecycleManager._();
  
  LifecycleManager._();

  void initialize() {
    WidgetsBinding.instance.addObserver(this);
    debugPrint('✅ LifecycleManager initialized');
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    debugPrint('✅ LifecycleManager disposed');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    switch (state) {
      case AppLifecycleState.resumed:
        debugPrint('📱 App resumed');
        _onAppResumed();
        break;
      case AppLifecycleState.inactive:
        debugPrint('📱 App inactive');
        break;
      case AppLifecycleState.paused:
        debugPrint('📱 App paused - saving data');
        _onAppPaused();
        break;
      case AppLifecycleState.detached:
        debugPrint('📱 App detached - final save');
        _onAppDetached();
        break;
      case AppLifecycleState.hidden:
        debugPrint('📱 App hidden');
        break;
    }
  }

  void _onAppResumed() {
    // La app volvió al primer plano
    // Aquí podrías refrescar datos si es necesario
  }

  void _onAppPaused() {
    // La app va a segundo plano - guardar datos inmediatamente
    _saveAllData();
  }

  void _onAppDetached() {
    // La app se está cerrando completamente - guardado final
    _saveAllData();
  }

  void _saveAllData() {
    // Guardar todos los datos de forma asíncrona pero inmediata
    DataService.instance.flushAllData().then((_) {
      debugPrint('💾 Data saved on lifecycle change');
    }).catchError((error) {
      debugPrint('❌ Error saving data on lifecycle change: $error');
    });
  }

  @override
  Future<bool> didPopRoute() async {
    // Se llamará cuando el usuario presione el botón de retroceso del sistema
    debugPrint('🔙 System back button pressed - saving data');
    _saveAllData();
    return super.didPopRoute();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    // Se llama cuando cambia el tamaño de pantalla, teclado, etc.
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    // Se llama cuando cambia el tema claro/oscuro del sistema
  }
}
