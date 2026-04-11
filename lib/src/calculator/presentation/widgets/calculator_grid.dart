import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/operation.dart';
import '../../domain/operations_registry.dart';
import '../../logic/calculator_engine.dart';
import 'operation_button.dart';
import 'bhaskara_input_dialog.dart';

class CalculatorGrid extends StatelessWidget {
  const CalculatorGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final registry = context.watch<OperationsRegistry>();
    final engine = context.read<CalculatorEngine>();

    final basicOps = registry.operations
        .where((op) => ['+', '-', '×', '÷'].contains(op.symbol))
        .toList();
    final extraOps = registry.operations
        .where((op) => !['+', '-', '×', '÷'].contains(op.symbol))
        .toList();

    return Column(
      children: [
        // Extra Operations including Bhaskara
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
          child: Row(
            children: [
              ...extraOps.map((op) {
                return Expanded(
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.only(right: 2),
                    child: OperationButton(
                      text: op.symbol,
                      color: const Color(0xFF687E8C),
                      onPressed: () => engine.onOperationPressed(op),
                    ),
                  ),
                );
              }),
              Expanded(
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.only(left: 2),
                  child: OperationButton(
                    text: 'Bhaskara',
                    color: const Color(0xFF687E8C),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => const BhaskaraInputDialog(),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // Main Pad
        Expanded(
          flex: 4, // Flexible relative to extraOps
          child: Column(
            children: [
              _buildRow([
                _buildButton(engine, '7'),
                _buildButton(engine, '8'),
                _buildButton(engine, '9'),
                _buildButton(engine, 'C', color: const Color(0xFF687E8C), action: engine.onClearPressed),
              ]),
              _buildRow([
                _buildButton(engine, '4'),
                _buildButton(engine, '5'),
                _buildButton(engine, '6'),
                _buildOpButton(engine, basicOps, '+'),
              ]),
              _buildRow([
                _buildButton(engine, '1'),
                _buildButton(engine, '2'),
                _buildButton(engine, '3'),
                _buildOpButton(engine, basicOps, '-'),
              ]),
              _buildRow([
                _buildButton(engine, '0'),
                _buildOpButton(engine, basicOps, '×'),
                _buildOpButton(engine, basicOps, '÷'),
                _buildButton(engine, '=', color: const Color(0xFF2E4959), action: engine.onEqualsPressed),
              ]),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRow(List<Widget> children) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _buildButton(
    CalculatorEngine engine,
    String text, {
    Color? color,
    VoidCallback? action,
  }) {
    // Default color for number buttons
    final btnColor = color ?? const Color(0xFF012340);
    return Expanded(
      child: OperationButton(
        text: text,
        color: btnColor,
        onPressed: action ?? () => engine.addDigit(int.parse(text)),
      ),
    );
  }

  Widget _buildOpButton(
    CalculatorEngine engine,
    List<Operation> ops,
    String symbol,
  ) {
    Operation? op;
    try {
      op = ops.firstWhere((o) => o.symbol == symbol);
    } catch (_) {
      op = null;
    }

    return Expanded(
      child: OperationButton(
        text: symbol,
        color: const Color(0xFF2E4959),
        onPressed: () => op != null ? engine.onOperationPressed(op) : null,
      ),
    );
  }
}
