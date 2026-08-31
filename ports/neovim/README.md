# Circadia for Neovim

Perceptually uniform, low-strain colorscheme engineered for continuous focus.
Generated from `spec/palette.json`.

## Flavours

- `circadia-light-parchment` — **Warm Parchment** (`#f7f2e6`)
- `circadia-dark-ember` — **Dark Classic (Warm Ember & Espresso)** (`#17130f`)
- `circadia-dark-plum` — **Dark Modern (Plum Noir)** (`#140e12`)
- `circadia-dark-forest` — **Dark Focus (Obsidian Pine)** (`#131714`)

`circadia-dark` and `circadia-light` are aliases for `dark-ember` and
`light-parchment`. Plain `circadia` follows `vim.g.circadia_mode`, falling
back to `vim.o.background`.

## Install

The port lives in `ports/neovim`, so put that directory on the runtimepath.
No `setup()` call is needed — `:colorscheme` is enough.

### vim.pack (Neovim 0.12+)

```lua
vim.pack.add({ "https://github.com/tanmaymanojgandhi/circadia" })

-- vim.pack puts the repo root on the runtimepath; the port is a subdirectory.
vim.opt.rtp:prepend(
  vim.fs.joinpath(vim.fn.stdpath("data"), "site/pack/core/opt/circadia/ports/neovim")
)

vim.cmd.colorscheme("circadia-dark-forest")
```

### lazy.nvim

```lua
{
  "tanmaymanojgandhi/circadia",
  lazy = false,
  priority = 1000,
  init = function(plugin)
    vim.opt.rtp:prepend(plugin.dir .. "/ports/neovim")
  end,
  config = function()
    vim.cmd.colorscheme("circadia-dark-forest")
  end,
}
```

### Manual

```sh
cp -r ports/neovim/colors ports/neovim/lua ~/.config/nvim/
```

```vim
colorscheme circadia-dark-forest
```

## Switching flavours

```lua
vim.cmd.colorscheme("circadia-dark-plum")
```

Or pick the flavour up front and use the generic name:

```lua
vim.g.circadia_mode = "dark_plum"
vim.cmd.colorscheme("circadia")
```

`require("circadia").setup({ mode = "dark_plum" })` remains available for
back-compatibility.
