# Neovim config

LazyVim. Extras are in `lazyvim.json`, keymaps in `lua/config/keymaps.lua`.
Format Lua with `stylua lua/`.

## Svelte

Svelte is deliberately not a LazyVim extra. The extra injected `typescript-svelte-plugin`
into vtsls's `globalPlugins`, loading the Svelte compiler into every tsserver in
every project (~60 MB each, and vtsls runs two). `svelte-language-server` is
pinned in `lua/plugins/mason.lua` instead and reaches `vim.lsp.enable()` through
mason-lspconfig's `automatic_enable`, which enables every installed Mason
package. Trade-off: no cross-file TS -> Svelte references or rename.

## Keymaps

`gd` peeks references and `gD` goes to the definition, except in TS/JS, where
LazyVim's vtsls config binds it to `typescript.goToSourceDefinition`.

`gd` and `gD` live in `lua/plugins/lsp.lua` under `servers["*"].keys`, not in
`keymaps.lua`. LazyVim sets its LSP keymaps per-buffer on LspAttach, and a
buffer-local mapping beats a global one.

## gitsigns

Current-line blame waits 1000ms. Each blame is a `git blame` subprocess, so a
shorter delay stutters in large repos.

## LSP servers

mason-lspconfig auto-enables every server installed in mason, whether a LazyVim
extra configures it or not. A server that shows up unwanted gets switched off
with `<name> = { enabled = false }` in `lua/plugins/lsp.lua`. That is why `oxfmt`
is disabled there: it is a formatter, and it was attaching to JS/TS/Svelte
buffers and advertising formatting.

basedpyright runs in `standard` mode. Its own default is `recommended`, which
reports every `Any`, unknown member type and missing stub as an error.
