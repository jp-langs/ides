<!-- README.md -->
# JPCL editor plugins

Build the Vim, Neovim and Sublime Text packages from the repository root
with `python3 scripts/package-editors.py`. CI also uploads them as
`jpcl-editors`. Syntax highlighting works without a language server.

| Editor | Installation | Optional language server |
| --- | --- | --- |
| [VS Code](jpcl/VSC/README.md) | Install the VSIX from the CI artifact | Set `jpcl.server.path` to the executable and reload |
| Vim 8+ | Extract `artifacts/jpcl-vim.zip` into `~/.vim/pack/jpcl/start/jpcl/` | See vim-lsp below |
| Neovim | Extract the same archive into `~/.local/share/nvim/site/pack/jpcl/start/jpcl/` | On 0.11+, add `vim.lsp.enable('jpcl')` to init.lua |
| Sublime Text | Copy `artifacts/JPCL.sublime-package` into Installed Packages | Install LSP and merge [these settings](jpcl/Sublime/LSP.example.json) into LSP.sublime-settings |

The language server is currently private. If you have access, follow the
server README to install its local package. Ensure
`jpcl-lsp` is on the editor's PATH. For Vim with the vim-lsp plugin use

```vim
if executable('jpcl-lsp')
  augroup jpcl_server
    autocmd!
    autocmd User lsp_setup call lsp#register_server({
          \ 'name': 'jpcl',
          \ 'cmd': {server_info -> ['jpcl-lsp', '--stdio']},
          \ 'allowlist': ['jpcl'],
          \ })
  augroup END
endif
```

## Development

Run `bun install --frozen-lockfile`, `bun run typecheck`, `bun run test`
and `bun run package` inside `jpcl/VSC`. The build copies the shared icons
from `images/`. F5 opens the repository examples.

From the repository root, run `vim -Nu NONE -n -es -S tests/editor.vim`
and `nvim --headless -u NONE -n -S tests/editor.vim`.

The Marketplace and Open VSX workflow accepts published releases tagged
`jpcl/vsc/vX.Y.Z` or legacy `vX.Y.Z` and manual dispatches. Version checks
use the extension manifest. Other editors are distributed as CI artifacts.
