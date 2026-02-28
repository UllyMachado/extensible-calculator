# Phase 0: Outline & Research

## Findings

### Bhaskara Logic Implementation
- **Decision**: Implement the solver as a pure Dart class with a static method or a dedicated solver class implementing a common calculator operation interface.
- **Rationale**: The project has an "extensible calculator" objective. Making the mathematical logic isolated ensures it can be plugged into the UI easily without coupling. Dart's `dart:math` library (`pow`, `sqrt`) is sufficient.
- **Alternatives considered**: Writing the logic directly inside a UI controller (Rejected due to Constitution III: State & Logic Separation).

### Edge Case Handling
- **Decision**: Return a structured data class (`QuadraticRoots` or similar) that explicitly models the state of the roots (e.g., TwoRealRoots, OneRealRoot, NoRealRoots) instead of throwing exceptions for `delta < 0`. Alternatively, use nullable values or an enum representing the result type.
- **Rationale**: Throwing exceptions for mathematically valid scenarios (like no real roots) is an anti-pattern. Structured algebraic data classes or an enum with nullable roots provide a safer and more predictable contract for the UI layer to consume.
- **Alternatives considered**: Returning a `List<double>` (Rejected as it doesn't clearly communicate the *absence* of roots vs empty lists, and lacks descriptive type safety). Returning `NaN` (Rejected as it's harder to handle cleanly in Dart UI).

### Handling `a = 0`
- **Decision**: Treat this as a validation error or throw an `ArgumentError`.
- **Rationale**: If `a = 0`, the equation is linear, not quadratic. The Bhaskara formula specifically applies to quadratic equations.
