# Changelog

All notable changes to the **Periline** extension will be documented in this file.

## [1.0.1] - 2026-12-26

### Changed
- Cleaned up `README.md` to keep only user-facing documentation (removed maintainer publishing instructions).

## [1.0.0] - 2026-12-26

### Added
- Initial unified Marketplace release (`hntdat0805.periline-theme`) bundling all three themes in one package:
  - **Color Theme (`Periline`)**: twilight slate-indigo workbench (`#2A2E56` editor, `#222345` sidebar, `#26294F` activity bar, `#2D3050` title bar, `#25254D` status bar) with 134 UI color tokens, 22 TextMate rules, 23 semantic token rules, and 6 bracket pair highlight colors.
  - **File Icon Theme (`Periline File Icons`)**: 47 Lucide rounded outline definitions (all folders closed + expanded with 55 semantic `folderNames` and visible explorer arrows, plus utility/document files) paired with 23 recolored monoline brand SVGs (Docker whales, Python, TypeScript/React, JavaScript/React, HTML, CSS/Sass, Svelte, Vue, Tailwind, Vite, ESLint, Dart, Godot, Rust, Go, Caddy, UV, Bun).
  - **Product Icon Theme (`Periline Icons`)**: 154 Lucide rounded outline glyphs covering Activity Bar, Sidebar, Panels, Git, Debug, Terminal, Status Bar, and Explorer controls.
- Marketplace icon (`assets/icon.png`, 256×256 PNG), gallery banner (`#2A2E56`), MIT license, and third-party license attributions.
- GitHub Actions release workflow (`.github/workflows/publish.yml`) supporting automated publishing to both Open VSX and VS Code Marketplace.

