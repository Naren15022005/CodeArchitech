import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';

class SnackBarHelper {
  // Colores personalizados para los diferentes tipos de mensajes
  static const Color _successColor = Color(0xFF51cf66);
  static const Color _errorColor = Color(0xFFff6b6b);
  static const Color _warningColor = Color(0xFFffd43b);
  static const Color _infoColor = Color(0xFF4dabf7);
  static const Color _darkBackground = Color(0xFF1A1B2E);

  // SnackBar de éxito
  static void showSuccess(BuildContext context, String message, {String? subtitle}) {
    _showCustomSnackBar(
      context,
      message,
      subtitle: subtitle,
      backgroundColor: _successColor,
      icon: FeatherIcons.checkCircle,
    );
  }

  // SnackBar de error
  static void showError(BuildContext context, String message, {String? subtitle}) {
    _showCustomSnackBar(
      context,
      message,
      subtitle: subtitle,
      backgroundColor: _errorColor,
      icon: FeatherIcons.xCircle,
    );
  }

  // SnackBar de advertencia
  static void showWarning(BuildContext context, String message, {String? subtitle}) {
    _showCustomSnackBar(
      context,
      message,
      subtitle: subtitle,
      backgroundColor: _warningColor,
      icon: FeatherIcons.alertTriangle,
    );
  }

  // SnackBar informativo
  static void showInfo(BuildContext context, String message, {String? subtitle}) {
    _showCustomSnackBar(
      context,
      message,
      subtitle: subtitle,
      backgroundColor: _infoColor,
      icon: FeatherIcons.info,
    );
  }

  // SnackBar para transacciones con íconos específicos
  static void showTransaction(BuildContext context, String type, String message, {String? subtitle}) {
    IconData icon;
    Color backgroundColor;
    
    if (type == 'income') {
      icon = FeatherIcons.trendingUp;
      backgroundColor = _successColor;
    } else {
      icon = FeatherIcons.trendingDown;
      backgroundColor = _errorColor;
    }

    _showCustomSnackBar(
      context,
      message,
      subtitle: subtitle,
      backgroundColor: backgroundColor,
      icon: icon,
    );
  }

  // Método base para crear SnackBars personalizados
  static void _showCustomSnackBar(
    BuildContext context,
    String message, {
    String? subtitle,
    required Color backgroundColor,
    required IconData icon,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
        elevation: 8,
        duration: duration,
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  // SnackBar para operaciones con capital disponible
  static void showCapitalUsage(BuildContext context, String amount, String action) {
    _showCustomSnackBar(
      context,
      '$action realizada exitosamente',
      subtitle: 'Capital usado: $amount',
      backgroundColor: const Color(0xFF9775fa),
      icon: FeatherIcons.dollarSign,
    );
  }

  // SnackBar para cambios de estado de negocio
  static void showBusinessStatusChange(BuildContext context, String businessName, String newStatus) {
    String statusText = '';
    IconData statusIcon = FeatherIcons.circle;
    Color statusColor = _infoColor;

    switch (newStatus) {
      case 'active':
        statusText = 'activado';
        statusIcon = FeatherIcons.play;
        statusColor = _successColor;
        break;
      case 'paused':
        statusText = 'pausado';
        statusIcon = FeatherIcons.pause;
        statusColor = _warningColor;
        break;
      case 'completed':
        statusText = 'finalizado';
        statusIcon = FeatherIcons.checkCircle;
        statusColor = _infoColor;
        break;
    }

    _showCustomSnackBar(
      context,
      'Negocio $statusText',
      subtitle: businessName,
      backgroundColor: statusColor,
      icon: statusIcon,
    );
  }
}
