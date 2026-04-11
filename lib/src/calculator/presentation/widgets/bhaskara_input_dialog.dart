import 'package:flutter/material.dart';
import '../../../../logic/calculators/bhaskara_solver.dart';
import '../../../../logic/calculators/models/quadratic_roots.dart';

class BhaskaraInputDialog extends StatefulWidget {
  const BhaskaraInputDialog({super.key});

  @override
  State<BhaskaraInputDialog> createState() => _BhaskaraInputDialogState();
}

class _BhaskaraInputDialogState extends State<BhaskaraInputDialog> {
  final _aController = TextEditingController();
  final _bController = TextEditingController();
  final _cController = TextEditingController();
  
  String? _result;
  String? _error;

  void _calculate() {
    setState(() {
      _result = null;
      _error = null;
    });

    final a = double.tryParse(_aController.text);
    final b = double.tryParse(_bController.text);
    final c = double.tryParse(_cController.text);

    if (a == null || b == null || c == null) {
      setState(() {
        _error = 'Por favor, insira valores numéricos válidos.';
      });
      return;
    }

    try {
      final roots = BhaskaraSolver.solve(a: a, b: b, c: c);
      setState(() {
        switch (roots.type) {
          case RootsType.twoRealRoots:
            _result = 'Raízes reais encontradas:\nx1 = ${roots.root1}\nx2 = ${roots.root2}';
            break;
          case RootsType.oneRealRoot:
            _result = 'Uma raiz real encontrada:\nx = ${roots.root1}';
            break;
          case RootsType.noRealRoots:
            _result = 'Não existem raízes reais (Delta < 0).';
            break;
          case RootsType.notQuadratic:
            _error = 'O coeficiente "a" não pode ser zero.';
            break;
        }
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    }
  }

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    _cController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Fórmula de Bhaskara'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Insira os coeficientes:'),
            const SizedBox(height: 8),
            TextField(
              controller: _aController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(labelText: 'Coeficiente a', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _bController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(labelText: 'Coeficiente b', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _cController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(labelText: 'Coeficiente c', border: OutlineInputBorder()),
            ),
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
            if (_result != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _result!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('FECHAR'),
        ),
        ElevatedButton(
          onPressed: _calculate,
          child: const Text('CALCULAR'),
        ),
      ],
    );
  }
}
