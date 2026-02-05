# nvim — personal Neovim configuration (grvmehto-18)

A lightweight, opinionated Neovim configuration focused on productivity and Markdown editing. This repository contains the user's init and plugin setup (via lazy.nvim) and a set of small utilities, including a rich Markdown ftplugin that provides list management, task toggles, and heading helpers.

---

## Table of Contents

- [Highlights](#highlights)
- [Requirements](#requirements)
- [Installation](#installation)
- [What’s included](#whats-included)
- [Markdown features & keymaps](#markdown-features--keymaps)
- [Configuration / Customization](#configuration--customization)
- [Contributing](#contributing)
- [License](#license)

---

## Highlights

- Minimal bootstrapping via `init.lua` which loads `Grv.core`, `Grv.lazy`, and a theme.
- Plugin management with `lazy.nvim` (lockfile included: `lazy-lock.json`).
- Useful Markdown ftplugin that:
  - Toggles bullets, numbered lists, and checkboxes (visual & normal mode).
  - Toggles task state (checked / unchecked) and bulk toggles.
  - Smart list conversion between bullets, checkboxes, and numbers.
  - Heading toggles (H1–H6) with cursor position preservation.
  - Visual header highlights for nicer Markdown rendering.

---

## Requirements

- Neovim (0.8+ recommended)
- Git
- A plugin manager (this config uses `lazy.nvim`)

---

## Installation

1. Clone this repository into your Neovim config directory:
   - Unix/macOS:
     ```sh
     git clone https://github.com/grvmehto-18/nvim.git ~/.config/nvim
     ```
   - Windows (PowerShell):
     ```powershell
     git clone https://github.com/grvmehto-18/nvim.git $env:LOCALAPPDATA\nvim
     ```

2. Install `lazy.nvim` (if you don't have it already). The config assumes `lazy.nvim` will manage plugins listed in the user's plugin setup. See `lazy.nvim` README for installation details.

3. Start Neovim. `lazy.nvim` should install plugins automatically the first time.

---

## What’s included (notable files)

- `init.lua` — launcher that requires core config and lazy loader:
  - require("Grv.core")
  - require("Grv.lazy")
  - require("current-theme")

- `after/ftplugin/markdown.lua` — Markdown ftplugin with:
  - Toggle functions for numbers, bullets, checkboxes (visual & normal).
  - Smart list toggle (convert between formats).
  - Task toggles (single line and visual selection).
  - Heading toggles (H1–H6).
  - Buffer-local keymaps and small safe helper commands for bulk task updates.
  - Header highlight color definitions for improved Markdown visuals.

- `lazy-lock.json` — pinned plugin commits used by lazy.nvim.

---

## Markdown features & keymaps

Commands (user commands created in the ftplugin — useful in visual mode to preserve selection):

- :ToggleNumberVisual — Toggle numbered list on selection
- :ToggleBulletVisual — Toggle bullet list on selection
- :ToggleCheckboxVisual — Toggle checkboxes on selection
- :ToggleTaskStateVisual — Toggle task checked/unchecked on selection
- :SmartListToggleVisual — Smart convert (numbers ↔ checkboxes ↔ bullets) on selection

Normal-mode functions (mapped to short keys):

Visual-mode keymaps (buffer-local)
- `v tn` — Toggle numbers on selected lines
- `v tb` — Toggle bullets on selected lines
- `v tc` — Toggle checkboxes on selected lines
- `v tt` — Toggle task state on selected lines
- `v tl` — Smart list toggle on selected lines

Normal-mode keymaps (buffer-local)
- `n tn` — Toggle numbers on current line
- `n tb` — Toggle bullets on current line
- `n tc` — Toggle checkbox on current line
- `n tt` — Toggle task state on current line
- `n tl` — Smart list toggle on current line

Task management (buffer-local leader keys)
- `<leader>tc` — Mark all tasks done in the buffer (safe helper, uses a search/replace)
- `<leader>tu` — Mark all tasks undone in the buffer

Heading toggles (buffer-local leader keys)
- `<leader>h1` — Toggle H1
- `<leader>h2` — Toggle H2
- `<leader>h3` — Toggle H3
- `<leader>h4` — Toggle H4
- `<leader>h5` — Toggle H5
- `<leader>h6` — Toggle H6

Notes:
- These mappings are local to Markdown buffers (the ftplugin sets `buffer = true`).
- The ftplugin prints simple success/failure messages for visual feedback.

---

## Configuration / Customization

- File: `after/ftplugin/markdown.lua`
  - Text width: `set.textwidth = 80` (change if you prefer a different wrap)
  - Spell checking: enabled via `set.spell = true`
  - Header colors are defined in variables `color1_bg`..`color6_bg` and `color_fg` — change these hex values to customize header highlights.

If you want to change keymaps, update the `vim.keymap.set` calls in the same ftplugin.

---

## Contributing

This repository represents a personal Neovim setup. If you'd like to suggest improvements or fixes:
- Open an issue describing the change or
- Fork, make changes, and open a PR with a clear description.

When contributing to the Markdown ftplugin, please test:
- Visual and normal mode behavior
- Cursor positioning when toggling headings
- Edge cases such as empty lines and existing formatted lines

---

## License

If you want this config to be open-source, add a `LICENSE` file. Common choice: MIT. (No license file is included by default — add one if you want to allow reuse.)

---

If you'd like, I can:
- Generate a LICENSE file (MIT / Apache-2.0 / etc.),
- Add a short CONTRIBUTING.md with PR guidelines,
- Or create a concise QUICKSTART section tailored to your preferred OS.
