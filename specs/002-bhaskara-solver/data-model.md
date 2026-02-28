# Phase 1: Data Model

## Entities

### `QuadraticRoots` (or `BhaskaraResult`)

A class to encapsulate the result of the Bhaskara calculation.

**Fields**:
- `root1`: `double?` (The first root, if any)
- `root2`: `double?` (The second root, if any)
- `type`: `RootsType` (Enum indicating the nature of the roots)

### `RootsType` (Enum)

Indicates the type of roots found to help the UI layer render appropriate messages.
- `TwoRealRoots` (Delta > 0)
- `OneRealRoot` (Delta = 0)
- `NoRealRoots` (Delta < 0)
- `NotQuadratic` (a = 0)

## Validation Rules

- The parameter `a` must not be 0 for a valid quadratic equation calculation.
- The parameters `a`, `b`, and `c` must be valid finite numbers (not NaN, not Infinity).
