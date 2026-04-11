import 'dart:math';
import 'models/quadratic_roots.dart';

class BhaskaraSolver {
  static QuadraticRoots solve({
    required double a,
    required double b,
    required double c,
  }) {
    if (a == 0) {
      throw ArgumentError(
        'The coefficient "a" cannot be zero for a quadratic equation.',
      );
    }

    final delta = (b * b) - (4 * a * c);

    if (delta > 0) {
      final root1 = (-b + sqrt(delta)) / (2 * a);
      final root2 = (-b - sqrt(delta)) / (2 * a);
      return QuadraticRoots(
        root1: root1,
        root2: root2,
        type: RootsType.twoRealRoots,
      );
    } else if (delta == 0) {
      final root1 = -b / (2 * a);
      return QuadraticRoots(root1: root1, type: RootsType.oneRealRoot);
    } else {
      return const QuadraticRoots(type: RootsType.noRealRoots);
    }
  }
}
