# Feature Specification: Bhaskara Formula Calculator

**Feature Branch**: `002-bhaskara-solver`  
**Created**: 2026-02-27  
**Status**: Draft  
**Input**: User description: "Insira uma função para calcular a fórmula de Bhaskara (Resolve equações do 2º grau). Comece identificando (a,b,c), calcule o discriminante delta (Delta =b^{2}-4ac) e, em seguida, aplique a fórmula para encontrar as duas raízes (x_{1},x_{2}). Se (Delta >0) há duas raízes reais, se (Delta =0) há uma, e se (Delta <0) não há nenhuma."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Solve equation with two real roots (Priority: P1)

As a user, I want to calculate the roots of a quadratic equation where the discriminant (Delta) is greater than zero, so I can find both distinct real roots.

**Why this priority**: Core functionality of the Bhaskara formula, representing the most common use case.

**Independent Test**: Can be independently tested by providing inputs where b² - 4ac > 0 and verifying that two unique roots are returned.

**Acceptance Scenarios**:

1. **Given** coefficients a=1, b=-3, c=2, **When** the calculation is performed, **Then** the roots x1=2 and x2=1 are returned.

---

### User Story 2 - Solve equation with one real root (Priority: P1)

As a user, I want to calculate the root of an equation where the discriminant is exactly zero, so I can find the single real root.

**Why this priority**: Essential mathematical correctness for the formula.

**Independent Test**: Can be independently tested by providing inputs where b² - 4ac = 0 and verifying that one root is returned.

**Acceptance Scenarios**:

1. **Given** coefficients a=1, b=-2, c=1, **When** the calculation is performed, **Then** a single root x=1 is returned.

---

### User Story 3 - Handle equation with no real roots (Priority: P1)

As a user, I want the system to identify when an equation has no real roots (Delta < 0), so I understand the mathematical nature of the equation.

**Why this priority**: Crucial for avoiding calculation errors (like square root of negative numbers) and providing correct mathematical feedback.

**Independent Test**: Can be independently tested by providing inputs where b² - 4ac < 0 and verifying the appropriate feedback.

**Acceptance Scenarios**:

1. **Given** coefficients a=1, b=1, c=1, **When** the calculation is performed, **Then** the system indicates there are no real roots.

### Edge Cases

- What happens when a = 0? (The equation becomes linear, not quadratic. System should probably return an error or handle it as a linear equation).
- How does system handle extremely large or small floating-point numbers?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST accept three numeric parameters (a, b, c) corresponding to the coefficients of a quadratic equation.
- **FR-002**: System MUST calculate the discriminant Delta using the formula: Delta = b^2 - 4ac.
- **FR-003**: System MUST apply the Bhaskara formula to find roots when Delta >= 0.
- **FR-004**: System MUST return exactly two real roots when Delta > 0.
- **FR-005**: System MUST return exactly one real root when Delta = 0.
- **FR-006**: System MUST explicitly indicate that there are no real roots when Delta < 0 without crashing.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of mathematical operations return the correct roots defined by standard mathematical principles based on a standard test suite.
- **SC-002**: System processes the calculation and returns results within 10ms for standard inputs.
- **SC-003**: 100% of cases where Delta < 0 are caught and handled gracefully without system exceptions or crashes.
