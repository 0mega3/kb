# Neovim setup (migration from Vim)

## Why Neovim?

- [Lua](https://www.lua.org/) (faster, native)
- Native LSP (no Node.js dependency like [coc.nvim](https://github.com/neoclide/coc.nvim))
- [AI plugins](#ai-agents) (opencode.nvim, avante.nvim, codecompanion.nvim)

## Core Plugins

- [lazy.nvim](https://lazy.folke.io/) — plugin manager
- [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) — colorscheme
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) — file tree
  (replaces [NERDTree](https://github.com/preservim/nerdtree))
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) — statusline & tabline
  (replaces [vim-airline](https://github.com/vim-airline/vim-airline))
  - [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) — advanced
    buffer list (alternative)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) — fuzzy finder
  (replaces [fzf.vim](https://github.com/junegunn/fzf.vim))
- [outline.nvim](https://github.com/hedyhli/outline.nvim) — LSP-based code outline
  (replaces [Tagbar](https://github.com/preservim/tagbar))
- [maximizer.nvim](https://github.com/0x00-ketsu/maximizer.nvim) — window maximizer

## Language Support

**Full IDE-like support requires:**

1. Treesitter parser (`:TSInstall <lang>`) — accurate syntax highlighting
   and code structure (AST).
2. LSP server (via Mason or system) — go-to-definition, rename, hover,
   diagnostics (linting/typing).
3. Formatter (registered in `conform.nvim`) — coding style (indentation,
   line breaks).
4. DAP adapter (via Mason) — breakpoints, stack inspection, step-through
   debugging.

```mermaid
flowchart LR

    subgraph Mason["Mason (package manager)"]
        MasonReg["mason.nvim<br/>(registry)"]
    end

    subgraph Install["Installation"]
        MasonLsp["mason-lspconfig.nvim<br/>(LSP servers)"]
        MasonInstl["mason-tool-installer.nvim<br/>(formatters, linters, DAP adapters)"]
    end

    subgraph LSP["LSP"]
        LspConf["nvim-lspconfig<br/>(configs)"]
        Blink["blink.cmp<br/>(completion)"]
    end

    subgraph Format["Formatting"]
        Treesitter["nvim-treesitter<br/>(parser, AST)"]
        Conform["conform.nvim<br/>(formatters)"]
    end

    subgraph DAP["Debugging"]
        Dap["nvim-dap<br/>(DAP client)"]
    end

    MasonReg --> MasonLsp
    MasonReg --> MasonInstl
    MasonLsp --> LspConf
    MasonInstl --> Conform
    MasonInstl --> Dap
    Treesitter -->|syntax| Editor
    Treesitter --> Conform
    Dap -.->|breakpoints, stack| Editor
    LspConf -.->|LSP| Blink
    Conform -.->|format| Editor["Editor buffer"]
    Blink -.->|complete| Editor
```

**Virtual Environments:**

- [venv-selector.nvim](https://github.com/linux-cultist/venv-selector.nvim) —
  Switch between Python virtual environments

**Mason Registry:**

| Language   | LSP / Type Checker                | Formatter / Linter                     | DAP (Debugger)     |
| :--------- | :-------------------------------- | :------------------------------------- | :----------------- |
| C/C++      | `clangd`                          | `clang-format`                         | `codelldb`         |
| TypeScript | `ts_ls`                           | `biome` (repl. `prettier` / `eslint`)  | `js-debug-adapter` |
| Python     | `pyright` (or `ty`)               | `ruff` (repl. `black`)                 | `debugpy`          |
| Erlang     | `elp`                             | `erlfmt` (via system)                  | `edb`              |
| Lua        | `lua_ls`                          | `stylua`                               | -                  |
| JSON       | `jsonls`                          | via LSP (or `prettier`)                | -                  |
| YAML       | `yamlls`                          | `yamlfmt` (or `prettier`)              | -                  |
| Docker     | `dockerls`                        | `dockerfmt` / `hadolint`               | -                  |
|            | `docker_compose_language_service` |                                        |                    |
| SQL        | `sqls`                            | `sqlfmt` / `sqruff` (repl. `sqlfluff`) | -                  |

> **Note:** The names in the table correspond to Mason package identifiers.
> For example, to install `typescript-language-server`, run `:MasonInstall ts_ls`.

## LSP & Completion

- [mason.nvim](https://github.com/mason-org/mason.nvim) — LSP server manager
- [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) —
  bridge for auto-installing LSP servers from the Mason registry
- [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim) —
  auto-installer for non-LSP tools (formatters, linters) from the Mason registry
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) — LSP configs
- [blink.cmp](https://github.com/Saghen/blink.cmp) — high-performance completion engine
  - [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) — snippet collection
  - [lazydev.nvim](https://github.com/folke/lazydev.nvim) — Lua-specific completion source
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) — completion engine (alternative)
  - [cmp-nvim-lsp](https://github.com/hrsh7th/cmp-nvim-lsp) — LSP source
  - [cmp-buffer](https://github.com/hrsh7th/cmp-buffer) — buffer source
  - [cmp-path](https://github.com/hrsh7th/cmp-path) — path source
  - [cmp-cmdline](https://github.com/hrsh7th/cmp-cmdline) — cmdline source
  - [lspkind.nvim](https://github.com/onsails/lspkind.nvim) — completion icons

## Formatting & Linting

- [conform.nvim](https://github.com/stevearc/conform.nvim) — lightweight formatter
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) — modern
  syntax highlighting (setup: `:TSInstall markdown cpp lua`;
  replaces regex-based highlighting with accurate AST parsing;
  requires `tree-sitter-cli` (`pacman -S tree-sitter-cli`))
- [nvim-autopairs](https://github.com/windwp/nvim-autopairs) — autopairs
  (supports multiple characters)
- [mermaid-formatter](https://github.com/chenyanchen/mermaid-formatter) — formatter
  for Mermaid diagrams

### Mermaid (injected)

`conform.nvim` formats `mermaid` code blocks inside `markdown` via
[injected formatter](https://github.com/stevearc/conform.nvim/blob/master/doc/advanced_topics.md)
/treesitter, calling [mermaid-formatter](https://github.com/chenyanchen/mermaid-formatter)
CLI (`mermaidfmt` in `PATH`).

**Install** (npm):

```bash
npm config edit
npm config set "prefix=${HOME}/.npm-global"
export PATH="$HOME/.npm-global/bin:$PATH" # add to shell config
npm install -g mermaid-formatter
```

**Config** (`conform.nvim`):

```lua
formatters_by_ft = {
    markdown = { "injected" },
    mermaid = { "mermaidfmt" },
}
formatters = {
    mermaidfmt = { command = "mermaidfmt", args = { "-" }, stdin = true },
}
```

> **Note:** `injected` is experimental; range formatting (`=` on selection) may
> drop indentation (see [conform #606](https://github.com/stevearc/conform.nvim/issues/606)).
> Use `format_on_save` or format the whole buffer.

## Build & Run

- [overseer.nvim](https://github.com/stevearc/overseer.nvim) — task runner
  (replaces `:!g++` / `<Leader>b`; define tasks once, run via `:OverseerRun`,
  shows output/errors, keeps history)
- [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) — terminal
  (floating/split; run commands without leaving nvim)

### Verification: TypeScript workflow via Overseer

**Concepts:**

- ECMA — organization (Ecma International) that creates standards
  (incl. ECMAScript).
- ECMAScript (ES) — standard of the JavaScript language (ES2023, ES2024, etc.).
  `ESNext` — latest standard version supported by TS.
- ESM (ECMAScript Modules) — module system in JS (`import`/`export`).
- CJS (CommonJS) — old Node.js module format (`require`/`module.exports`).
- `NodeNext` uses ESM/CJS depending on `package.json`
  (`"type": "module"` → ESM, `"type": "commonjs"` → CJS).

**Project setup:**

1. `package.json`:

   ```json
   {
     "name": "ts_test",
     "version": "1.0.0",
     "scripts": {
       "build": "tsc"
     },
     "devDependencies": {
       "typescript": "*"
     }
   }
   ```

2. `tsconfig.json`:

   ```json
   {
     "compilerOptions": {
       "target": "ESNext",
       "module": "NodeNext",
       "moduleResolution": "NodeNext",
       "strict": true,
       "outDir": "./dist",
       "rootDir": "./src"
     },
     "include": ["src/**/*"]
   }
   ```

3. `src/index.ts` (the trap):

   ```ts
   interface User {
     name: string;
     age?: number;
   }

   const user: User = { name: "Neo" };

   // Type assertion bypasses static analysis
   const role = (user as any).role;

   // Compiles successfully, but crashes at runtime:
   // TypeError: Cannot read properties of undefined (reading 'toUpperCase')
   console.log(role.toUpperCase());
   ```

**Workflow:**

1. Install dependencies: `npm install`
2. Check types: `<leader>ob` → "TypeScript Workflow" → "check"
   Result: Success (compiler trusts the `as any` cast).
3. Build: `<leader>ob` → "TypeScript Workflow" → "build"
   Result: Success (`dist/index.js` generated).
4. Run: `node dist/index.js`
   Result: TypeError (runtime failure):
   `TypeError: Cannot read properties of undefined (reading 'toUpperCase')`

> **Note:** Static checks are not a guarantee of logic correctness
> (use unit tests for complex flows).

## Debugging

- [nvim-dap](https://github.com/mfussenegger/nvim-dap) — DAP debugger
  (replaces [Vimspector](https://github.com/puremourning/vimspector))
  - [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui) — IDE-like UI
    (variables, breakpoints, stack, REPL)
  - [nvim-dap-virtual-text](https://github.com/theHamsta/nvim-dap-virtual-text) —
    shows variable values inline

**DAP Chain (see `:h dap.txt`):**
`DAP-Client (nvim-dap) → Debug Adapter (per lang) → Debugger (per lang) → Debugee`

**[Setup](https://codeberg.org/mfussenegger/nvim-dap/wiki/Debug-Adapter-installation):**

- **Adapters** via Mason (`:MasonInstall` or
  [auto](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim)):
  - C/C++/Rust: [codelldb](https://github.com/vadimcn/codelldb).
    _Note: Adapter & Debugger merge in one process._
  - JS/TS: [js-debug-adapter](https://github.com/microsoft/vscode-js-debug).
    _Note: Uses Node.js [V8 Inspector](https://nodejs.org/api/inspector.html)
    as Debugger.
    See [VS Code debugging docs](https://code.visualstudio.com/docs/nodejs/nodejs-debugging)
    for config logic (TypeScript: enable `"sourceMap": true` in `tsconfig.json`)._
- **Debuggers** via system:
  - C/C++/Rust: `gdb` (`sudo pacman -S gdb`)
  - JS/TS: `nodejs` (`sudo pacman -S nodejs`)

**JS/TS Runtime:**

> **Version Management**: Use **[nvm](https://github.com/nvm-sh/nvm)**.
>
> 1. Install: `sudo pacman -S nvm`.
> 2. Init: Add `source /usr/share/nvm/init-nvm.sh` to shell config.
> 3. Use: Create `.nvmrc` in project root and run `nvm use`.
>    _Local packages depend on the specific Node version._

- **Base Install**: `sudo pacman -S nodejs npm`.
  _Note: `npx` (package runner) is included with `npm`._
- **Local** (Per-project, recommended):
  - Install: `npm install --save-dev typescript ts-node`.
  - _Note: `--save-dev` adds them to `devDependencies` in `package.json`._
  - Run: `npx tsc`, `npx ts-node`.
  - _Note: `typescript` package includes `tsc` (compiler) and `tsserver` (LSP);
    `ts-node` runs `.ts` directly, skipping manual pre-compilation
    (e.g., `npx tsc src/index.ts` or `npx tsc` for whole project)._
- **Global** (System-wide):
  - Prefer `pacman`: `sudo pacman -S typescript ts-node`.
  - Or npm (without sudo):
    1. `npm config set prefix ~/.npm-global`
    2. Add `~/.npm-global/bin` to `$PATH`.
    3. `npm install -g typescript ts-node`.
  - _Avoid `sudo npm -g` (conflicts with pacman ownership)._

### Verification: C++ DAP test

1. Create test.cpp with this content:

   ```cpp
   #include <iostream>
   #include <vector>
   int main() {
     std::vector<int> v = {1, 2, 3, 4, 5};
     int sum = 0;
     for (int i = 0; i < v.size(); ++i) {
       sum += v[i]; // Breakpoint here
       std::cout << v[i] << "\n";
     }
     return 0;
   }
   ```

2. Compile with debug info: `g++ -g -O0 -o test test.cpp`
3. Debug in Neovim:

   - Open `test.cpp`
   - Place breakpoint on `sum += v[i]` (`<leader>db`)
   - Start debugging (`<F5>`), select executable `./test`
   - Check:
     - Execution stops at the breakpoint (arrow →).
     - `<leader>du` opens UI showing variables `v, sum, i`.
     - `<F10>` steps over to the next line.

## Git Integration

- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) — git signs &
  hunk operations
- [lazygit.nvim](https://github.com/kdheepak/lazygit.nvim) — integration with
  lazygit TUI
- [neogit](https://github.com/NeogitOrg/neogit) — magit-like interface for
  Neovim (alternative)

## AI Agents

- [opencode.nvim](https://github.com/sudo-tee/opencode.nvim) — Neovim ↔
  OpenCode bridge (send context, review edits)
- [avante.nvim](https://github.com/yetone/avante.nvim) — Cursor-like experience
  (sidebar chat, inline edits, diff apply; optional built-in RAG)
- [codecompanion.nvim](https://github.com/olimorris/codecompanion.nvim) —
  chat + inline interactions

## Structure

```text
~/.config/nvim/
├── init.lua
└── lua
    ├── config
    │   ├── basics.lua
    │   └── lazy.lua
    ├── overseer
    │   └── template
    │       └── user
    │           ├── cmake_workflow.lua
    │           ├── cpp_build.lua
    │           └── ts_workflow.lua
    └── plugins
        ├── autopairs.lua
        ├── bufferline.lua
        ├── conform.lua
        ├── dap.lua
        ├── gitsigns.lua
        ├── gruvbox.lua
        ├── lazygit.lua
        ├── lsp.lua
        ├── lualine.lua
        ├── maximizer.lua
        ├── neogit.lua
        ├── neotree.lua
        ├── opencode.lua
        ├── overseer.lua
        ├── telescope.lua
        ├── toggleterm.lua
        └── treesitter.lua
```

## Config

See [dots](../dots/.config/nvim) for the full `~/.config/nvim` directory.
