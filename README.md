# Periline

**Periline** (*Periwinkle + Line*) is an all-in-one theme extension for **Antigravity IDE**, **Visual Studio Code**, **Cursor**, and **VSCodium**. It combines a twilight slate-indigo workbench, *Shades of Purple*-inspired syntax highlighting, and a hybrid **Lucide + monoline brand SVG** icon suite — all in a single extension (`hntdat0805.periline-theme`).

## What's Included

1. **Color Theme — `Periline`** (`themes/periline-color-theme.json`)
   - 134 workbench colors, 22 TextMate syntax rules, 23 semantic token rules, and 6 bracket pair highlight colors.
2. **File Icon Theme — `Periline File Icons`** (`themes/periline-file-icons.json`)
   - **47 Lucide definitions** for all folders (closed + expanded, 55 semantic `folderNames`, arrows kept visible) and utility/document files (`.env*`, `.gitignore`, `alembic.ini`, `pyproject.toml`, `README.md`, `LICENSE`, `*.json`, `*.yml`, `*.sh`, `*.md`, etc.).
   - **23 recolored monoline brand SVGs** keeping recognizable logos — including Docker whales (`Dockerfile` `#7DD3FC`, `docker-compose*.yml` `#FF8FA3`, `.dockerignore` `#98A2DB`), Python, TypeScript/React, JavaScript/React, HTML, CSS/Sass, Svelte, Vue, Tailwind, Vite, ESLint, Dart, Godot, Rust, Go, Caddy, UV, and Bun.
3. **Product Icon Theme — `Periline Icons`** (`themes/periline-product-icons.json`)
   - **154 Lucide rounded outline glyphs** for the Activity Bar, Sidebar, Panels, Git, Debug, Terminal, Status Bar, and Explorer controls.
4. *(Optional, repo only)* **Antigravity Chat/Home Theme Plugin** (`antigravity-theme-plugin/periline/`) for matching Antigravity UI & Home Glow.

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
| Inputs / Keybindings / Cards | `#343866` |
| Primary Accent / Focus / Active Tab | `#8E84FF` |
| Foreground Text | `#EDF0FF` |

### Syntax Highlighting
| Token | Hex | Style |
| --- | --- | --- |
| Comments | `#B983FF` | Italic |
| Keywords / Storage / Logical Ops / `this` | `#FF9D00` | Normal (italic for `this`/`self`) |
| Functions / Methods / Properties | `#FAD000` | Normal |
| Variables / Parameters / Types | `#9EFFFF` | Normal |
| Numbers / Constants / Invalid | `#FF628C` | Normal |
| Strings / Inserted | `#A5FF90` | Normal |
| Punctuation / Operators | `#E1EFFF` | Normal |

---

## Installation

### From Marketplace *(after publishing)*
1. Open **Extensions** (`Ctrl+Shift+X`).
2. Search for **`Periline`** (`hntdat0805.periline-theme`) and click **Install**.
3. Activate all three parts:
   - **Color Theme:** `Ctrl+Shift+P` → `Preferences: Color Theme` → **`Periline`**
   - **File Icon Theme:** `Ctrl+Shift+P` → `Preferences: File Icon Theme` → **`Periline File Icons`**
   - **Product Icon Theme:** `Ctrl+Shift+P` → `Preferences: Product Icon Theme` → **`Periline Icons`**

### From Source (Local `.vsix` + Antigravity Plugin)
```powershell
git clone https://github.com/HNTDat0805/periline.git
cd periline
.\install.ps1                 # Antigravity IDE
.\install.ps1 -Target vscode  # Visual Studio Code
```

---

## Publishing to Marketplaces

1. **Make the GitHub repo public** (recommended so Marketplace repository links resolve publicly).
2. **Create Publisher & Personal Access Tokens:**
   - **Open VSX** (Antigravity IDE, Cursor, VSCodium): register namespace `hntdat0805` at [open-vsx.org](https://open-vsx.org/) and create an access token (`OVSX_PAT`).
   - **VS Code Marketplace**: create publisher `hntdat0805` at [marketplace.visualstudio.com/manage](https://marketplace.visualstudio.com/manage) and generate an Azure DevOps PAT with *Marketplace (Manage)* scope (`VSCE_PAT`).
3. **Publish via CLI (one-liner):**
   ```powershell
   npx --yes @vscode/vsce package --no-dependencies
   npx --yes ovsx publish periline-theme-1.0.0.vsix -p "<OVSX_PAT>"
   npx --yes @vscode/vsce publish --packagePath periline-theme-1.0.0.vsix -p "<VSCE_PAT>"
   ```
4. **Or publish automatically via GitHub Actions:** add `OVSX_PAT` and/or `VSCE_PAT` under **Settings → Secrets and variables → Actions**, then push a tag:
   ```powershell
   git tag v1.0.0
   git push origin v1.0.0
   ```

---

## Attribution & Licenses

- **Periline** — MIT License ([LICENSE](LICENSE))
- **Lucide Icons** (`themes/lucide.woff`) — ISC License
- **Catppuccin Icons** (base geometry for the 23 recolored monoline brand SVGs) — MIT License

See [THIRD_PARTY_LICENSES.txt](THIRD_PARTY_LICENSES.txt) for full third-party license notices.
