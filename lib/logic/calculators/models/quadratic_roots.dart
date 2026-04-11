enum RootsType { twoRealRoots, oneRealRoot, noRealRoots, notQuadratic }

class QuadraticRoots {
  final double? root1;
  final double? root2;
  final RootsType type;

  const QuadraticRoots({this.root1, this.root2, required this.type});
}
