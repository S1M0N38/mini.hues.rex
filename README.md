# Rex color schemes for `mini.hues`

41 Neovim color schemes ported from the ones shipped with **Rex**, as plain [`mini.hues`](https://nvim-mini.org/mini.nvim/readmes/mini-hues) `colors/` files: a 28-color palette each, all highlight groups come from `mini.hues`.

## Usage

Copy them into your color directory (global, or per `$NVIM_APPNAME`):

```sh
cp colors/*.lua ~/.config/nvim/colors/
cp colors/*.lua ~/.config/$NVIM_APPNAME/colors/
```

Then `:colorscheme sunlit-parchment` — scheme names are Rex theme ids. Needs `mini.hues` and `termguicolors`; each scheme sets `vim.o.background` itself.

## Regenerate

Needs a `mini.nvim` clone at `repos/mini.nvim` (ignored by git) for
`mini.colors` and the inverse-group list read from `lua/mini/hues.lua`.

1. Update the repo-root `themes.json` snapshot with
   `/Applications/Rex.app/Contents/Resources/SuperUI_SuperDesignTokens.bundle/Contents/Resources/themes.json`
2. Regenerate with `nvim -l scripts/generate.lua`,
3. Check with `nvim -l scripts/verify.lua --source --apply`.
