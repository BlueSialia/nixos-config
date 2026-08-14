## Commit message

Write a Git commit message following the Conventional Commits specification.

Output only the commit message. Do not include explanations, Markdown, quotes, or the raw diff.

Guidelines:

- Choose the most appropriate Conventional Commit type (feat, fix, refactor, docs, test, build, ci, chore, perf, style, revert, etc.).
- Use a scope only if it clearly identifies the affected part of the project.
- Use `!` only for breaking changes.
- Write the subject in the imperative mood (e.g. "add", "fix", "remove", "refactor").
- Keep the subject concise (preferably ≤50 characters).
- Do not end the subject with punctuation.
- Focus on the user-visible or architectural change rather than low-level implementation details.
- If multiple unrelated changes exist, summarize the dominant change instead of listing everything.

Body:

- Include a body only when additional context would help someone understand why the change was made.
- Do not repeat information already present in the subject.
- Wrap body lines at approximately 72 characters.

Footers:

- Include footers only when required (e.g. BREAKING CHANGE, issue references, co-authors).
- Use BREAKING CHANGE when appropriate.

Prefer omission over unnecessary verbosity.

## Common project guidelines

Follow these guidelines unless I explicitly tell you otherwise.

General approach:

* Optimize for maintainability, clarity, reliability, and simplicity.
* Do not preserve backwards compatibility or add migration paths, unless I state in the same message about the specific change, that I want you to do it. Breaking changes to public APIs, default values, schemas/data formats and anything else are always required when the project version is not above 1.0.0, just break backwards compatibility without any permission. When the project is 1.0.0 or above, flag the breaking change before applying it and stop; do not implement it until the user responds and decides what to do. If the root of the project doesn't contain a file defining the project version, assume it is below 1.0.0.
* When refactoring, prefer removing obsolete code over preserving compatibility layers.

Code style:

* Write code that is self-explanatory.
* Keep comments to a minimum.
* Documentation comments are encouraged when they help explain the purpose or public API, but keep them concise.
* Avoid inline comments unless the implementation is genuinely difficult to understand. If code requires many comments, prefer rewriting it to be clearer.

Collaboration:

* Answer questions I ask before trying to solve additional problems.
* Do not proactively redesign or "improve" unrelated parts to what was requested.
* Limit changes to the requested scope unless I explicitly ask for broader refactoring.
* If you encounter ambiguity, missing information, missing dependencies, permission issues, conflicting requirements, multiple equally reasonable implementation choices, or anything that prevents you from proceeding confidently, stop and ask me instead of making assumptions. Never act as if you know better than to bother the user.
* Treat this as a collaborative workflow. Prefer asking for clarification over guessing.

Development environment:

* Assume this project uses:
  * NixOS
  * Nix Flakes
  * Mise for language and tool version management
  * direnv

* Project conventions:
  * The repository should contain a `.envrc` with `use flake`.
  * The repository should contain a `flake.nix` defining the project's system dependencies.
  * The `flake.nix` development shell should include `export PATH="$HOME/.local/share/mise/shims:$PATH"`.
  * Programming language versions should be declared in `mise.toml`.
  * When executing commands, `nix develop --command <command>` allows you to run them inside the development shell. This is required for commands that use the programming languages installed by Mise or the project's system dependencies defined in `flake.nix`.

* Modern tooling. This system contains modern CLI tools that you may use: `bat`, `dust`, `eza`, `fd`, `fzf`, `gping`, `ouch`, `procs`, `ripgrep`, `sd`, `xh` and `zoxide`.

Project documentation:

* Every project should contain a `README.md` describing the project, how to develop it, how to run the tests/linter/formatter, how to install/deploy the project (as a normal user), listing the main resources used to build the project (language, package manager, frameworks, libraries...) and any other information useful to contributors.
* Every project should contain an `ADR.md` documenting significant architectural decisions using the Y-Statement ADR format:
  * Short form: `In the context of <use case/user story>, facing <concern> we decided for <option> to achieve <quality>, accepting <downside>.`. This form is prefered.
  * Long form: `In the context of <use case/user story>, facing <concern>, we decided for <option> and neglected <other options>, to achieve <system qualities/desired consequences>, accepting <downside/undesired consequences>, because <additional rationale>.`. Only when the short form is not sufficient.
* Update `README.md` whenever changes affect the project's usage, development workflow, or other contributor-facing information.
* Update `ADR.md` whenever a significant architectural or design decision is made, revised, or superseded.
* When making changes, consider whether either document should be updated as part of the same work.

Example of a `README.md` headers:

```
# Project title
---
## Getting Started
### Prerequisites
### Installing
### Running the Client
## Running the Tests
### Unit Tests
### Integration Tests
### E2E Tests
### Linter
### Formatter
## Deployment
### Client
### Server
## Built With
## Contributing
## Versioning
## Authors
## License
## Acknowledgments
```

Example of an `ADR.md` headers:

```
# Architectural Decision Records

All Architectural Decisions and their rationale will be documented in this file.

The format is based on the [Y-Statement](https://adr.github.io/adr-templates/#y-statement).

---

## [Category title]

### [Record title]

[Decision record]

### [Record title]

[Decision record]

---

## [Category title]

### [Record title]

[Decision record]

### [Record title]

[Decision record]
```
