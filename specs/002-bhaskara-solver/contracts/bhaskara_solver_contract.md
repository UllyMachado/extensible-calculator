# API Contract: Bhaskara Solver

Since this is a Flutter utility rather than a remote API, the contract is defined by the Dart class signature.

## `BhaskaraSolver`

**Method**: `solve`
**Type**: `static`

### Request / Inputs
- `a` (double): The quadratic coefficient. MUST NOT be 0.
- `b` (double): The linear coefficient.
- `c` (double): The constant term.

### Response / Outputs
- **Type**: `QuadraticRoots` (See data-model.md)

### Errors
- `ArgumentError`: Thrown if `a == 0`.

## Example Usage

```dart
try {
  final result = BhaskaraSolver.solve(a: 1.0, b: -3.0, c: 2.0);
  // Handle result based on result.type
} on ArgumentError catch (e) {
  // Handle a=0 case
}
```
