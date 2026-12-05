# Security policy (public)

Stillbind is maintained by one developer. This page covers the **shipped reader application** and the release binaries published from this repository. It does not cover experimental or unreleased subsystems.

## Reporting a vulnerability

Please do **not** open a public issue for a suspected security vulnerability.

Use GitHub’s private vulnerability reporting on this repository (**Security → Report a vulnerability**). Reports go only to the maintainer. Please include:

- What happens, and what you expected
- Steps to reproduce (a small crafted sample file is usually decisive)
- Stillbind version and Windows version

## What helps

Sample files that trigger crashes/hangs in document parsers are the highest-value reports for a document reader — release builds abort on panic, so a reproducible crash is treated as a security bug, not a cosmetic one.

## Scope notes

- The reader works offline and sends no telemetry; anything that makes it contact a server unexpectedly is in scope.
- Browser-handoff actions (Search/Define/Translate/Research) intentionally open your browser with selected text — that behavior is documented in the [privacy policy](https://sonujhaaa.github.io/stillbind/privacy.html) and is not a vulnerability.
- Please do not test against systems you do not own, and do not include private documents in reports unless they are yours and contain nothing sensitive.
