import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../logic/calculator_engine.dart';

class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CalculatorEngine>(
      builder: (context, engine, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          alignment: Alignment.bottomRight,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (engine.state.history.isNotEmpty)
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    engine.state.history,
                    style: const TextStyle(fontSize: 24, color: Color(0xFF687E8C)),
                  ),
                ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.bottomRight,
                child: Text(
                  engine.state.display,
                  style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Color(0xFFF2F2F2)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
