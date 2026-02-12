import 'package:flutter/material.dart';

// Importamos las pantallas de tus módulos
// ASEGÚRATE DE CREAR ESTOS ARCHIVOS EN LOS SIGUIENTES PASOS
import 'modules/home/home_screen.dart';
import 'modules/simulator/simulator_screen.dart';
import 'modules/training/training_screen.dart';
import 'modules/performance/performance_screen.dart';
import 'modules/services/services_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Lista de pantallas para la barra inferior
  final List<Widget> _screens = [
    const HomeScreen(),       // Índice 0: Home
    ServicesScreen(),         // Índice 1: Servicios
    const PerformanceScreen(),// Índice 2: Perfil
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        backgroundColor: Colors.white,
        indicatorColor: Theme.of(context).primaryColor.withOpacity(0.1),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.miscellaneous_services_outlined),
            selectedIcon: Icon(Icons.miscellaneous_services),
            label: 'Servicios',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}