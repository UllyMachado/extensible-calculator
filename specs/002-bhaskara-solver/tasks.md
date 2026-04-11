---
description: "Task list for Bhaskara Formula Calculator implementation"
---

# Tasks: Bhaskara Formula Calculator

**Input**: Design documents from `/specs/002-bhaskara-solver/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/bhaskara_solver_contract.md

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story in accordance with Constitution II (Test-First Reliability).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [x] T001 Create project directories for `lib/logic/calculators/models/` and `test/logic/calculators/`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T002 Create `RootsType` enum and `QuadraticRoots` model in `lib/logic/calculators/models/quadratic_roots.dart`
- [x] T003 Create `BhaskaraSolver` class skeleton in `lib/logic/calculators/bhaskara_solver.dart`
- [x] T004 Initialize test file `test/logic/calculators/bhaskara_solver_test.dart`

**Checkpoint**: Foundation ready - user story implementation can now begin.

---

## Phase 3: User Story 1 - Solve equation with two real roots (Priority: P1) 🎯 MVP

**Goal**: Calculate the roots of a quadratic equation where the discriminant (Delta) > 0.

**Independent Test**: Provide inputs where b² - 4ac > 0 and verify two distinct real roots are returned.

### Tests for User Story 1 ⚠️

> **NOTE: Write these tests FIRST, ensure they FAIL before implementation**

- [x] T005 [P] [US1] Write unit test for positive Delta in `test/logic/calculators/bhaskara_solver_test.dart`

### Implementation for User Story 1

- [x] T006 [US1] Implement discriminant Delta >= 0 logic in `BhaskaraSolver.solve` in `lib/logic/calculators/bhaskara_solver.dart`

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently.

---

## Phase 4: User Story 2 - Solve equation with one real root (Priority: P1)

**Goal**: Calculate the root of an equation where the discriminant is exactly zero.

**Independent Test**: Provide inputs where b² - 4ac = 0 and verify one root is returned.

### Tests for User Story 2 ⚠️

- [x] T007 [P] [US2] Write unit test for zero Delta in `test/logic/calculators/bhaskara_solver_test.dart`

### Implementation for User Story 2

- [x] T008 [US2] Update `solve` method to correctly handle Delta == 0 in `lib/logic/calculators/bhaskara_solver.dart`

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently.

---

## Phase 5: User Story 3 - Handle equation with no real roots & Edge Cases (Priority: P1)

**Goal**: Identify when an equation has no real roots (Delta < 0) and handle `a=0` errors.

**Independent Test**: Provide inputs where b² - 4ac < 0 or `a=0` and verify appropriate results.

### Tests for User Story 3 ⚠️

- [x] T009 [P] [US3] Write unit test for negative Delta in `test/logic/calculators/bhaskara_solver_test.dart`
- [x] T010 [P] [US3] Write unit test for `a=0` throwing `ArgumentError` in `test/logic/calculators/bhaskara_solver_test.dart`

### Implementation for User Story 3

- [x] T011 [US3] Update `solve` method for Delta < 0 in `lib/logic/calculators/bhaskara_solver.dart`
- [x] T012 [US3] Add validation for `a=0` in `BhaskaraSolver.solve` in `lib/logic/calculators/bhaskara_solver.dart`

**Checkpoint**: All user stories should now be independently functional.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories and code quality

- [x] T013 [P] Run `dart format .` and `flutter analyze` to ensure Constitution IV (Lint & Style) compliance
- [x] T014 [P] Verify quickstart.md example works with the finalized code

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: Can start immediately
- **Foundational (Phase 2)**: Depends on Phase 1
- **User Stories (Phase 3-5)**: Must follow numerical order as they iteratively modify the same static class method `BhaskaraSolver.solve`.
- **Polish (Phase 6)**: Depends on all user stories completing.

### Within Each User Story

- Tests MUST be written and FAIL before implementation
- Story complete before moving to next priority

### Parallel Opportunities

- Tests within the same story can be written in parallel (T009 and T010).
- Foundational model creation (T002) and class skeletons (T003) can be worked on concurrently if necessary.

---

## Implementation Strategy

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready
2. Add User Story 1 → Test independently → Works for standard equations (Delta > 0)
3. Add User Story 2 → Test independently → Works for single root (Delta = 0)
4. Add User Story 3 → Test independently → Handles non-real roots & edge cases securely
5. Polish code formatting and documentation

## Notes

- [P] tasks = different files or orthogonal additions, no dependencies
- [Story] label maps task to specific user story for traceability
- Verify tests fail before implementing (TDD cycle)
- Stop at any checkpoint to validate story independently
