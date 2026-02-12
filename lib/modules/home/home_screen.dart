import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const navyBackgroundColor = Color(0xFF001F5B);
    return Scaffold(
      backgroundColor: navyBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.directions_boat, size: 80, color: Colors.white),
                SizedBox(height: 24),
                Text(
                  'Navy PFA - Armada del Ecuador',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                Text(
                  'Bienvenido a la aplicación oficial para autoevaluación, entrenamiento y consulta de servicios de la Armada del Ecuador.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                Text(
                  'Versión 1.0.0',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- WIDGET PERSONALIZADO PARA LOS BOTONES (TARJETAS BLANCAS) ---
class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Color Azul Navy para los iconos y texto dentro del botón blanco
    const navyTextColor = Color(0xFF001F5B);

    return Material(
      color: Colors.white, // Botón blanco puro
      borderRadius: BorderRadius.circular(8), // Bordes un poco más redondeados
      elevation: 2, // Una pequeña sombra para que resalte del fondo
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 45,
                color: navyTextColor, // Icono Azul
              ),
              const SizedBox(height: 15),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: navyTextColor, // Texto Azul
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}