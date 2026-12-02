---
paths:
  - "**/*.py"
---

<!-- Installed from the dotfiles repo (src/config/claude/rules/python.md): edit it there. -->

# Python conventions

## Module-level constants

A named constant costs the reader a jump away from where the value is used.
Extract one when that cost buys something:

- **Consistency:** several places must change together.
- **Discoverability:** it's a tunable (threshold, limit, URL) someone will look for.
- **Interface:** other modules or tests use it.
- **Cost:** it's expensive or bulky to build inline (compiled regex, lookup table).
- **Meaning:** the name explains something the surrounding code doesn't.

Otherwise, inline it,
especially when a keyword argument already names the value (`timeout=30`),
and for messages and format strings.
Don't merge values that are only coincidentally equal.
Consider a parameter default when callers may want to vary it,
and an Enum for a set of related values.
