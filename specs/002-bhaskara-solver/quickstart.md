# Quickstart

## How to use the Bhaskara Solver

The Bhaskara solver is provided as a pure Dart utility. You do not need any UI to test or use it.

```dart
import 'package:first_app_ueg_20261/logic/calculators/bhaskara_solver.dart';
import 'package:first_app_ueg_20261/logic/calculators/models/quadratic_roots.dart';

void main() {
  // Equation: x^2 - 3x + 2 = 0
  // a = 1, b = -3, c = 2
  
  final result = BhaskaraSolver.solve(a: 1, b: -3, c: 2);
  
  if (result.type == RootsType.TwoRealRoots) {
    print('Roots are: ${result.root1} and ${result.root2}');
  } else if (result.type == RootsType.OneRealRoot) {
    print('Single root is: ${result.root1}');
  } else if (result.type == RootsType.NoRealRoots) {
    print('The equation has no real roots.');
  }
}
```
