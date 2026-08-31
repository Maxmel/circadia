# Circadia for WezTerm

Colour schemes for [WezTerm](https://wezterm.org), generated from `spec/palette.json`.

## Install

Copy the schemes into WezTerm's colour directory:

```sh
mkdir -p ~/.config/wezterm/colors
cp circadia-*.toml ~/.config/wezterm/colors/
```

Then select one in `~/.config/wezterm/wezterm.lua`:

```lua
config.color_scheme = 'Circadia Dark Focus (Obsidian Pine)'
```

WezTerm reads the scheme name from the `[metadata]` block, not the filename.

## Modes

- `circadia-light-parchment.toml` — **Circadia Warm Parchment** (`#f7f2e6`)
- `circadia-dark-ember.toml` — **Circadia Dark Classic (Warm Ember & Espresso)** (`#17130f`)
- `circadia-dark-plum.toml` — **Circadia Dark Modern (Plum Noir)** (`#140e12`)
- `circadia-dark-forest.toml` — **Circadia Dark Focus (Obsidian Pine)** (`#131714`)
