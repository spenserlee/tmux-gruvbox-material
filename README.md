# tmux-gruvbox-material

A [tmux](https://github.com/tmux/tmux) theme based on the
[gruvbox-material](https://github.com/sainnhe/gruvbox-material) colorscheme,
using the **material** foreground palette.

Six variants, one per `background` hardness for dark and light:

| Variant        | File                                       | Background | Foreground |
|----------------|--------------------------------------------|------------|------------|
| Dark Hard      | `tmux-gruvbox-material-dark-hard.conf`     | `#1d2021`  | `#d4be98`  |
| Dark Medium    | `tmux-gruvbox-material-dark-medium.conf`   | `#282828`  | `#d4be98`  |
| Dark Soft      | `tmux-gruvbox-material-dark-soft.conf`     | `#32302f`  | `#d4be98`  |
| Light Hard     | `tmux-gruvbox-material-light-hard.conf`    | `#f9f5d7`  | `#654735`  |
| Light Medium   | `tmux-gruvbox-material-light-medium.conf`  | `#fbf1c7`  | `#654735`  |
| Light Soft     | `tmux-gruvbox-material-light-soft.conf`    | `#f2e5bc`  | `#654735`  |

## Installation

### Tmux Plugin Manager (TPM)

Add to your `.tmux.conf`:

```bash
set -g @plugin 'spenserlee/tmux-gruvbox-material'
set -g @tmux-gruvbox-material 'dark-medium'   # or any variant above
```

Then hit `prefix + I` to fetch and source it.

### Manual

```bash
run-shell ~/path/to/tmux-gruvbox-material/gruvbox-material.tmux dark-medium
```

## Options

Set these in `.tmux.conf` before the plugin loads:

| Option                             | Default                                        | Description            |
|------------------------------------|------------------------------------------------|------------------------|
| `@gruvbox_material_widgets`        | `#(~/.local/bin/tmux-widget)`                  | Widget text (right)    |
| `@gruvbox_material_time_format`    | `%T`                                           | strftime time format   |
| `@gruvbox_material_date_format`    | `%Y-%m-%d`                                     | strftime date format   |
| `@gruvbox_material_status_interval`| `5`                                            | Status refresh seconds |

## Dependencies

The status line uses powerline separators, so your font needs the glyphs
(e.g. any [Nerd Font](https://github.com/ryanoasis/nerd-fonts) or Powerline
font).

## Attribution

- [gruvbox-material](https://github.com/sainnhe/gruvbox-material) colorscheme from [sainnhe](https://github.com/sainnhe/)
- Structure inspired by [tmux-everforest](https://github.com/sainnhe/tmux-everforest) and [tmux-ayu](https://github.com/spenserlee/tmux-ayu).
