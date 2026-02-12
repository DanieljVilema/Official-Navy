import 'package:flutter/material.dart';

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Rendimiento')),
      body: const Center(
        child: Text('Aquí irán las gráficas de progreso'),
      ),
    );
  }
}