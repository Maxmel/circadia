# Circadia for herdr

[herdr](https://herdr.dev) is a terminal workspace manager for AI coding agents.

## Flavours

* **`light-parchment`**: ☀️ Warm Parchment (Daylight Reading)
* **`dark-ember`**: ☕ Dark Classic — Warm Ember & Espresso
* **`dark-plum`**: 🍇 Dark Modern — Plum Noir
* **`dark-forest`**: 🌲 Dark Focus — Obsidian Pine

## Install

Copy the `[theme.custom]` block from your chosen flavour into
`~/.config/herdr/config.toml`, then reload:

```sh
herdr server reload-config
```

`[theme.custom]` overrides individual tokens, so leave `[theme] name` at
whatever you already use — `"terminal"` inherits the surrounding terminal
palette, which pairs with the `iterm2`/`kitty`/`alacritty` ports.

## Requirements

`sidebar_bg`, `active_row_bg` and `selection_bg` need **herdr 0.8.2+**.
Earlier versions report them via `herdr config check` and ignore them, which
leaves the active Space row inheriting the terminal's bright-black — a text
tone, and far too light for a filled row.

## Notes

`accent` fills the active tab, which herdr labels in black. Dark flavours use
`ui.accent`; light uses `ui.border`, since every light-mode syntax colour is
a foreground tone too dark to carry a black label.

ANSI-mapped tokens follow what the `alacritty`/`kitty` ports emit, so a
herdr pane agrees with the terminal beneath it — not `spec/token-map.md`
section 4, whose Day/Night table predates the four modes.
