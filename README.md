# ColorCycle Advanced

Xournal++ Plugin for cycling through pen and highlighter colors.

This plugin is based off of the default ColorCycle plugin by Roland Lötscher, with the following changes:

1. The color palette is automatically loaded and does not need to be manually specified in the plugin file.
2. The palette is divided into two portions, the first for pen colors and the second for highlighter colors. By default, the first 7 colors are for the pen and the last 4 are for the highlighter. To change this, edit the `last_pen_index` variable in `main.lua`.
3. Both the pen and highlighter sub-palettes can be cycled both forwards and backwards.

## Keyboard shortcuts

| Shortcut        | Action                     |
| --------------- | -------------------------- |
| `<Alt>[`        | Previous pen color         |
| `<Alt>]`        | Next pen color             |
| `<Alt><Shift>[` | Previous highlighter color |
| `<Alt><Shift>]` | Next highlighter color     |