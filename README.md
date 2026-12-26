# Periline

**Periline** (*Periwinkle + Line*) is a cohesive, self-contained customization bundle for **Antigravity IDE** and **Visual Studio Code**, pairing a luminous twilight slate-indigo workbench with *Shades of Purple*-inspired syntax highlighting, a hybrid **Lucide + monoline brand SVG** icon pack (`v2.1.0`), and the matching **Periline** Antigravity Chat/Home theme plugin.

---

## Color Palette

### Workbench
| Surface | Hex |
| --- | --- |
| Editor / Main Canvas | `#2A2E56` |
| Sidebar / Panel / Terminal | `#222345` |
| Activity Bar | `#26294F` |
| Title Bar | `#2D3050` |
| Status Bar | `#25254D` |
| Inputs / Keybindings / Elevated Cards | `#343866` |
| Primary Accent / Focus / Active Tab Border | `#8E84FF` |
| Foreground Text | `#EDF0FF` |

### Syntax Highlighting (*Shades of Purple*-inspired)
| Token | Hex | Style |
| --- | --- | --- |
| Comments | `#B983FF` | Italic |
| Keywords / Storage / Logical Ops | `#FF9D00` | Normal |
| Functions / Methods / Properties | `#FAD000` | Normal |
| Variables / Parameters / Types | `#9EFFFF` | Normal |
| Numbers / Constants | `#FF628C` | Normal |
| Strings | `#A5FF90` | Normal |
| Punctuation / Operators | `#E1EFFF` | Normal |

*(Includes matching `editor.semanticTokenColorCustomizations` and 6 bracket pair highlight colors.)*

---

## Periline Icons (`local.periline-icons` `v2.1.0`)

A single local package delivers both UI and Explorer icons:

- **154 Product / Activity Bar & UI icons** — thin rounded outline glyphs from **Lucide**.
- **47 Lucide file & folder definitions** — all folders (closed + expanded, 55 semantic `folderNames` with explorer arrows kept visible) plus utility/document files (`.env*`, `.gitignore`, `alembic.ini`, `pyproject.toml`, `README.md`, `LICENSE`, `*.json`, `*.yml`, `*.sh`, `*.md`, etc.).
- **23 monoline brand SVGs** — preserves recognizable tech logos while matching the rounded outline aesthetic and Periline pastel palette:
  - **Docker whales:** `Dockerfile` (`#7DD3FC`), `docker-compose*.yml` (`#FF8FA3`), `.dockerignore` (`#98A2DB`)
  - `python`, `typescript`, `typescript-react`, `javascript`, `javascript-react`, `html`, `css`, `sass`, `svelte`, `vue`, `tailwind`, `vite`, `eslint`, `dart`, `godot`, `rust`, `go`, `caddy`, `uv`, `bun`.

---

## Repository Layout

```text
periline/
├── install.ps1                          # One-command installer (Antigravity IDE or VS Code)
├── ide/
│   └── settings.theme.json              # Workbench, syntax, semantic & icon theme settings
├── icon-theme/
│   ├── periline-icons-2.1.0.vsix        # Ready-to-install local VSIX package
│   └── source/                          # Unpacked icon theme source (JSON, font, SVGs)
└── antigravity-theme-plugin/
    └── periline/                        # Antigravity Chat / Home UI theme plugin
```

---

## Quick Install (Windows PowerShell)

```powershell
git clone https://github.com/HNTDat0805/periline.git
cd periline
.\install.ps1                 # Antigravity IDE
.\install.ps1 -Target vscode  # Visual Studio Code
```

The installer:
1. Installs `icon-theme/periline-icons-2.1.0.vsix`.
2. Backs up your existing `settings.json` to `settings.json.bak` and merges only the theme/syntax/icon keys from `ide/settings.theme.json`.
3. *(Antigravity only)* Copies `antigravity-theme-plugin/periline` into `%USERPROFILE%\.gemini\config\plugins\periline`.

After installing:
1. Press `Ctrl+Shift+P` and run **`Developer: Reload Window`**.
2. In Antigravity, open **Settings > Appearance > Preset** (Dark mode) and select **`Periline`**.

---

## Attribution & Licenses

- **Lucide Icons** (`lucide.woff`) — [ISC License](https://github.com/lucide-icons/lucide/blob/main/LICENSE)
- **Catppuccin Icons** (base geometry for the 23 recolored monoline brand SVGs) — MIT License (see `icon-theme/source/LICENSE-catppuccin-icons.txt`)
