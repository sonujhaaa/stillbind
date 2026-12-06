# Stillbind

Stillbind is a document reader for Windows. It reads PDF, EPUB, DOCX, XPS, comics and more in one native app — offline, no account, with your library stored on your own device.

- **Website:** https://sonujhaaa.github.io/stillbind/
- **Downloads:** [Releases](https://github.com/sonujhaaa/stillbind/releases) — Windows x64 executable (`.exe`, 17.5 MB) and portable ZIP (8.4 MB), each with a SHA-256 checksum
- **Privacy:** https://sonujhaaa.github.io/stillbind/privacy.html
- **Support:** [GitHub Issues](https://github.com/sonujhaaa/stillbind/issues) — please redact logs before attaching them (they can contain file paths and document names)

## How it works

1. You add documents — pick files, drag and drop, open with the app, or watch a folder. Files stay where they are.
2. The app parses them locally (each format has its own parser) into one internal form.
3. You read everything in one place: fixed-layout pages are drawn by the GPU as text and vectors; reflowable books are typeset into pages by the same engine.
4. Library, progress, highlights and covers stay in a local database on your device. Nothing is uploaded during reading.

## This repository

Only the website, release assets, and support configuration live here. The application is developed in a separate, private repository; release binaries are built there and published here.

## Publishing a release

From a machine with [GitHub CLI](https://cli.github.com) authenticated:

```powershell
pwsh -File tools/publish-release.ps1 -Version 1.0.0 -ArtifactsDir C:\path\to\dist
```

This creates a **draft** release with the `.exe`, `.zip`, optional `.msix`, checksums and build info, so it can be reviewed before publishing. While releases are prereleases, the website buttons link the current preview tag directly (GitHub’s `releases/latest` never resolves to a prerelease). After the first stable release, switch the two links in `index.html` (marked with a comment) to `releases/latest/download/<asset>` so future releases need no site edit.

## Website

Plain static HTML/CSS with no build step, no analytics, and no external fonts or trackers. Deployed to GitHub Pages by `.github/workflows/pages.yml` on every push to `main`. Colors and the book mark match the app’s own branding (`#15171C` chrome surface, white open-book glyph).
