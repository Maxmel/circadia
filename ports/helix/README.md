# Circadia for Helix

Themes for [Helix](https://helix-editor.com), generated from `spec/palette.json`.

## Install

```sh
mkdir -p ~/.config/helix/themes
cp circadia-*.toml ~/.config/helix/themes/
```

Then set it in `~/.config/helix/config.toml`:

```toml
theme = "circadia-dark-forest"
```

The theme name is the filename without `.toml`.

## Flavours

- `circadia-light-parchment` — **Warm Parchment** (`#f7f2e6`)
- `circadia-dark-ember` — **Dark Classic (Warm Ember & Espresso)** (`#17130f`)
- `circadia-dark-plum` — **Dark Modern (Plum Noir)** (`#140e12`)
- `circadia-dark-forest` — **Dark Focus (Obsidian Pine)** (`#131714`)

`circadia-dark` and `circadia-light` are aliases for `dark-ember` and
`light-parchment`, matching the tmux and herdr ports.
