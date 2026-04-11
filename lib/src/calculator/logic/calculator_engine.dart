import 'package:flutter/foundation.dart';
import '../domain/operation.dart';
import 'calculator_state.dart';

class CalculatorEngine extends ChangeNotifier {
  CalculatorState _state = CalculatorState.initial();

  CalculatorState get state => _state;

  void addDigit(int digit) {
    String newDisplay;
    String newHistory = _state.history;
    if (_state.isNewNumber || _state.display == '0') {
      newDisplay = digit.toString();
      // If we just finished an equals, we might want to append a separator or just keep appending
    } else {
      newDisplay = _state.display + digit.toString();
    }

    _state = _state.copyWith(display: newDisplay, history: newHistory, isNewNumber: false);
    notifyListeners();
  }

  void onOperationPressed(Operation operation) {
    if (operation.argCount == 0) {
      // Unary operation like sqrt or square
      final current = double.tryParse(_state.display) ?? 0;
      final result = operation.execute(current);
      _state = _state.copyWith(
        display: _formatResult(result),
        history: '${_state.history}${operation.symbol}(${_state.display}) ',
        isNewNumber: true,
      );
    } else {
      // Binary operation
      String updatedHistory = _state.history;
      if (!_state.isNewNumber) {
        updatedHistory += '${_state.display} ${operation.symbol} ';
      } else if (_state.pendingOperation != null) {
        // User changed operation without inputting a new number
        if (updatedHistory.isNotEmpty) {
          // Replace the last operation symbol
          updatedHistory = updatedHistory.substring(0, updatedHistory.length - 2) + '${operation.symbol} ';
        } else {
          updatedHistory += '${_state.display} ${operation.symbol} ';
        }
      }

      if (_state.pendingOperation != null && !_state.isNewNumber) {
        _calculate();
      }

      _state = _state.copyWith(
        accumulator: double.tryParse(_state.display),
        pendingOperation: operation,
        history: updatedHistory,
        isNewNumber: true,
      );
    }
    notifyListeners();
  }

  void onEqualsPressed() {
    if (_state.pendingOperation != null && !_state.isNewNumber) {
      String updatedHistory = '${_state.history}${_state.display} = ';
      _calculate();
      _state = _state.copyWith(
        pendingOperation: null,
        accumulator: null,
        history: updatedHistory,
        isNewNumber: true,
      );
      notifyListeners();
    }
  }

  void onClearPressed() {
    _state = CalculatorState.initial();
    notifyListeners();
  }

  void _calculate() {
    if (_state.pendingOperation == null || _state.accumulator == null) return;

    final current = double.tryParse(_state.display) ?? 0;
    try {
      final result = _state.pendingOperation!.execute(
        _state.accumulator!,
        current,
      );
      _state = _state.copyWith(display: _formatResult(result));
    } catch (e) {
      _state = _state.copyWith(display: 'Error');
    }
  }

  String _formatResult(double result) {
    if (result.isInfinite || result.isNaN) return 'Error';
    if (result == result.toInt()) {
      return result.toInt().toString();
    }
    return result.toString();
  }
}
