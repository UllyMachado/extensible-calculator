import 'package:flutter_test/flutter_test.dart';
import 'package:first_app_ueg_20261/logic/calculators/bhaskara_solver.dart';
import 'package:first_app_ueg_20261/logic/calculators/models/quadratic_roots.dart';

void main() {
  group('BhaskaraSolver', () {
    test('Should return TwoRealRoots for equation with delta > 0', () {
      // a=1, b=-3, c=2 => Delta = 9 - 8 = 1
      // x = (3 +/- 1) / 2 => x1 = 2, x2 = 1
      final result = BhaskaraSolver.solve(a: 1.0, b: -3.0, c: 2.0);

      expect(result.type, RootsType.twoRealRoots);
      expect(result.root1, 2.0);
      expect(result.root2, 1.0);
    });

    test('Should return OneRealRoot for equation with delta == 0', () {
      // a=1, b=-2, c=1 => Delta = 4 - 4 = 0
      // x = 2 / 2 => x = 1
      final result = BhaskaraSolver.solve(a: 1.0, b: -2.0, c: 1.0);

      expect(result.type, RootsType.oneRealRoot);
      expect(result.root1, 1.0);
      expect(result.root2, isNull);
    });

    test('Should return NoRealRoots for equation with delta < 0', () {
      // a=1, b=1, c=1 => Delta = 1 - 4 = -3
      final result = BhaskaraSolver.solve(a: 1.0, b: 1.0, c: 1.0);

      expect(result.type, RootsType.noRealRoots);
      expect(result.root1, isNull);
      expect(result.root2, isNull);
    });

    test('Should throw ArgumentError if a == 0', () {
      expect(
        () => BhaskaraSolver.solve(a: 0.0, b: -3.0, c: 2.0),
        throwsArgumentError,
      );
    });
  });
}
