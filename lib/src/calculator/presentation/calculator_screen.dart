import 'package:flutter/material.dart';
import 'widgets/calculator_display.dart';
import 'widgets/calculator_grid.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calculadora Extensível',
          style: TextStyle(fontSize: 16),
        ),
        toolbarHeight: 35,
      ),
      body: const SafeArea(
        child: Column(
          children: [
            Expanded(flex: 1, child: CalculatorDisplay()),
            const Divider(height: 1),
            const Expanded(flex: 3, child: CalculatorGrid()),
          ],
        ),
      ),
    );
  }
}
