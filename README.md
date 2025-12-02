# harmony.nvim

A minimal dark Neovim colorscheme built for optimal readability and visual harmony.

It was heavily inspired by the colorscheme from [opencode.ai](https://opencode.ai).

## Features

- **Dark theme** optimized for long coding sessions
- **Semantic highlighting** with distinct colors for different syntax elements
- **Full LSP support** including diagnostics, signs, and underlines
- **Git integration** with support for git signs and diff highlighting
- **Plugin compatibility** including floating windows, completion menus, and more
- **Markdown support** with proper heading, code block, and emphasis styling

## Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Primary | `#fab283` | Functions, tags, emphasized elements |
| Secondary | `#5c9cf5` | Keywords, statements, headings |
| Accent | `#9d7cd8` | Numbers, constants, bold text |
| Red | `#e06c75` | Variables, errors, deletions |
| Orange | `#f5a742` | Special elements, warnings |
| Green | `#7fd88f` | Strings, success indicators, additions |
| Cyan | `#56b6c2` | Operators, info messages |
| Yellow | `#e5c07b` | Types, changes, emphasis |
| Foreground | `#e0e0e0` | Main text |
| Background | `#121212` | Editor background |
| Comment | `#6a6a6a` | Comments, line numbers |

## Installation

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "gustavosvalentim/harmony.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd([[colorscheme harmony]])
  end,
}
```

### Using [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "gustavosvalentim/harmony.nvim",
  config = function()
    vim.cmd([[colorscheme harmony]])
  end
}
```

### Manual Installation

1. Clone the repository:
```bash
git clone https://github.com/gustavosvalentim/harmony.nvim ~/.config/nvim/colors/harmony
```

2. Add to your `init.lua`:
```lua
vim.cmd([[colorscheme harmony]])
```

## Supported Plugins

The theme includes built-in support for:

- **LSP** - Full diagnostic support with underlines and signs
- **Git Signs** - Add, change, and delete indicators
- **Diff** - Clear visual diff highlighting
- **Floating Windows** - Styled borders and titles
- **Completion Menus** - Custom Pmenu colors
- **Markdown** - Headers, code blocks, links, and emphasis

## Syntax Highlighting

- **Comments** - Italicized, muted gray
- **Keywords** - Blue (secondary color)
- **Functions** - Orange/gold (primary color)
- **Variables** - Red
- **Strings** - Green
- **Numbers** - Purple (accent color)
- **Types** - Yellow
- **Operators** - Cyan

## Screenshots

*Screenshots coming soon*

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MIT License - see LICENSE file for details
