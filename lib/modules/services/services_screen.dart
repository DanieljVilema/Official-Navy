import 'package:flutter/material.dart';
import '../simulator/simulator_screen.dart';
import '../training/training_screen.dart';
import '../performance/performance_screen.dart';

class ServicesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const navyBackgroundColor = Color(0xFF001F5B);
    return Scaffold(
      backgroundColor: navyBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Servicios',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 20.0),
              child: Text(
                'Menú de Servicios',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  _MenuTile(
                    icon: Icons.calculate_outlined,
                    label: 'SIMULADOR PFA',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SimulatorScreen()),
                      );
                    },
                  ),
                  _MenuTile(
                    icon: Icons.fitness_center_outlined,
                    label: 'PLAN ENTRENAMIENTO',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => TrainingScreen()),
                      );
                    },
                  ),
                  _MenuTile(
                    icon: Icons.person_outline,
                    label: 'HOJA DE VIDA',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PerformanceScreen()),
                      );
                    },
                  ),
                  _MenuTile(
                    icon: Icons.chat_bubble_outline,
                    label: 'CONSULTAS I.A.',
                    onTap: () {
                      // Aquí deberías poner la pantalla de Chatbot si existe
                    },
                  ),
                  _MenuTile(
                    icon: Icons.restaurant_menu,
                    label: 'NUTRICIÓN',
                    onTap: () {
                      // Aquí deberías poner la pantalla de Nutrición si existe
                    },
                  ),
                  _MenuTile(
                    icon: Icons.menu_book_outlined,
                    label: 'REGLAMENTOS',
                    onTap: () {
                      // Aquí deberías poner la pantalla de Reglamentos si existe
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
    const navyTextColor = Color(0xFF001F5B);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      elevation: 2,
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
                color: navyTextColor,
              ),
              const SizedBox(height: 15),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: navyTextColor,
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
