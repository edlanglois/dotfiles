---
paths:
  - "**/test_*.py"
  - "**/*_test.py"
  - "**/conftest.py"
  - "**/tests/**"
  - "**/test/**"
  - "**/*_test.go"
  - "**/*.test.*"
  - "**/*.spec.*"
---

<!-- Installed from the dotfiles repo (src/config/claude/rules/testing.md): edit it there. -->

# Writing tests

Tests catch regressions and show how code is meant to be used.
A test is worth keeping when its failures are meaningful:
it fails when something callers rely on breaks, and the failure shows what broke.
Tests that fail on harmless changes or are hard to read do the opposite:
people learn to update them without checking whether the code is right.

## Depth

Match effort to risk.
Checks range from cheap to thorough:
- **Smoke:** the code runs without error.
  Catches crashes, import errors and broken wiring.
- **Properties:** output shapes, invariants, round trips, agreement with a simple reference.
  Useful when the exact output is hard to pin down.
- **Exact:** specific inputs give specific outputs,
  worked out independently rather than with the code's own logic.

Go further where bugs are likely, costly or silent:
intricate logic, numerics, data transforms, widely used interfaces.
Simple glue code may need only a smoke test.
Skip tests that can't plausibly fail, like checking that a constructor stores its arguments.

## What to assert

Test what callers observe: return values, raised errors and visible side effects.
Don't test how the code gets there: internal call sequences, intermediate state,
or incidental details like log wording, unless callers rely on them.
Test at the most stable boundary that makes the behaviour easy to observe.
That's usually the public interface,
but an internal function with intricate logic and a clear contract can be tested directly.
Mock external boundaries (network, clock, randomness, slow services)
to keep tests fast and deterministic, and prefer real objects elsewhere.
Asserting a call is fine when the call is the behaviour, e.g. sending a request.

## Readability

The test itself should show the setup, the action and the expected result.
Prefer literal inputs and expected values; some repetition is fine.
Avoid helpers, fixtures and mock setups that hide what is being tested.

## Failures

When a test fails, find out why; change the expectation only if it was wrong.
When fixing a bug, check that the regression test fails without the fix.

Follow the project's existing test conventions.
