# Stillbind — website, downloads & support

Public home of **Stillbind**, a fast, private, native document reader.

- **Website:** https://sonujhaaa.github.io/stillbind/ (GitHub Pages)
- **Downloads:** [Releases](https://github.com/sonujhaaa/stillbind/releases) — Windows portable ZIP + MSIX, with SHA-256 checksums
- **Benchmarks:** https://sonujhaaa.github.io/stillbind/benchmarks.html — dated, reproducible measurements with method
- **Privacy:** https://sonujhaaa.github.io/stillbind/privacy.html
- **Support:** [GitHub Issues](https://github.com/sonujhaaa/stillbind/issues) — please redact logs before attaching (paths/document names)

This repository contains only the website, release assets, and support configuration. The Stillbind application itself is developed in a separate, private repository; release binaries are built there and published here.

## Publishing a release

From a machine with [GitHub CLI](https://cli.github.com) authenticated:

```powershell
pwsh -File tools/publish-release.ps1 -Version 1.0.0 -ArtifactsDir C:\path\to\dist
```

This creates (or reuses) the `v<Version>` GitHub Release in this repo and uploads the ZIP, MSIX, and `.sha256` files found in the artifacts directory. Review the draft, add release notes, then publish it — the website’s Download buttons point at `releases/latest`.

## Website

Plain static HTML/CSS, no build step, no analytics, no external fonts or trackers. Deployed to GitHub Pages by `.github/workflows/pages.yml` on every push to `main`.
