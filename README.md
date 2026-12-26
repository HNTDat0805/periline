# my_ide_style — Obsidian Violet / Twilight Indigo

A cohesive, self-contained customization bundle for **Antigravity IDE** (and **Visual Studio Code**) featuring a twilight slate-indigo workbench, *Shades of Purple*-inspired syntax highlighting, a hybrid **Lucide + monoline brand SVG** icon pack (`v2.1.0`), and the matching **Obsidian Violet** Antigravity Chat/Home theme plugin.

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

*(Also includes matching `editor.semanticTokenColorCustomizations` and 6 bracket pair highlight colors.)*

---

## Hybrid Icon Theme (`local.obsidian-violet-icons` `v2.1.0`)

One single local package provides both UI and Explorer icons:

- **154 Product / Activity Bar & UI icons** — thin rounded outline glyphs from **Lucide**.
- **47 Lucide file & folder definitions** — all folders (closed + expanded, 55 semantic `folderNames` with explorer arrows kept visible) plus utility/document files (`.env*`, `.gitignore`, `alembic.ini`, `pyproject.toml`, `README.md`, `LICENSE`, `*.json`, `*.yml`, `*.sh`, `*.md`, etc.).
- **23 monoline brand SVGs** — preserves recognizable tech logos while matching the rounded outline aesthetic and Twilight Indigo pastel palette:
  - **Docker whales:** `Dockerfile` (`#7DD3FC`), `docker-compose*.yml` (`#FF8FA3`), `.dockerignore` (`#98A2DB`)
  - `python`, `typescript`, `typescript-react`, `javascript`, `javascript-react`, `html`, `css`, `sass`, `svelte`, `vue`, `tailwind`, `vite`, `eslint`, `dart`, `godot`, `rust`, `go`, `caddy`, `uv`, `bun`.

---

## Repository Layout

```text
my_ide_style/
├── install.ps1                                 # One-command installer (Antigravity IDE or VS Code)
├── ide/
│   └── settings.theme.json                     # Workbench, syntax, semantic & icon theme settings
├── icon-theme/
│   ├── obsidian-violet-icons-2.1.0.vsix        # Ready-to-install local VSIX package
│   └── source/                                 # Unpacked icon theme source (JSON, font, SVGs)
└── antigravity-theme-plugin/
    └── obsidian-violet/                        # Antigravity Chat / Home UI theme plugin
```

---

## Quick Install (Windows PowerShell)

**Antigravity IDE (default):**

```powershell
.\install.ps1
```

**Visual Studio Code:**

```powershell
.\install.ps1 -Target vscode
```

The installer:
1. Installs `icon-theme/obsidian-violet-icons-2.1.0.vsix`.
2. Backs up your existing `settings.json` to `settings.json.bak` and merges only the theme/syntax/icon keys from `ide/settings.theme.json` (your other settings are untouched).
3. *(Antigravity only)* Copies `antigravity-theme-plugin/obsidian-violet` into `%USERPROFILE%\.gemini\config\plugins\obsidian-violet`.

After installing:
1. Press `Ctrl+Shift+P` and run **`Developer: Reload Window`**.
2. In Antigravity, open **Settings > Appearance > Preset** (Dark mode) and select **`Obsidian Violet`**.

---

## Attribution & Licenses

- **Lucide Icons** (`lucide.woff`) — [ISC License](https://github.com/lucide-icons/lucide/blob/main/LICENSE)
- **Catppuccin Icons** (base geometry for the 23 recolored monoline brand SVGs) — MIT License (see `icon-theme/source/LICENSE-catppuccin-icons.txt`)
