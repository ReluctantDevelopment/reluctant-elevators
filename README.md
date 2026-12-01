# reluctant-elevators

Simple, config-driven elevators for FiveM, built on [ox_lib](https://github.com/overextended/ox_lib).

<p align="center">
  <img src=".github/preview.png" alt="Elevator keypad UI: current floor and selecting a floor" width="520">
</p>

- Clean keypad-style elevator UI, or the ox_lib context menu if you prefer it
- Press E (ox_lib text UI) or [ox_target](https://github.com/overextended/ox_target) interaction
- Fade-to-black travel with optional elevator sound
- Shows which floor you are on
- `/elevatorcoords` copies your position as a `vec4`, ready to paste into the config
- Works with any framework, since it only needs ox_lib

## Install

1. Install [ox_lib](https://github.com/overextended/ox_lib/releases/latest).
2. Drop `reluctant-elevators` into your resources folder.
3. Add `ensure reluctant-elevators` to your `server.cfg`, after `ox_lib`.

## Config

Everything is in `config.lua`.

| Option | Default | What it does |
|---|---|---|
| `menu` | `'nui'` | `'nui'` for the elevator panel, `'context'` for the ox_lib menu |
| `interact` | `'textui'` | `'textui'` for press E, `'target'` for ox_target |
| `distance` | `1.5` | How close you need to be to use an elevator |
| `travelTime` | `1500` | Time in ms the screen stays black while travelling |
| `sound` | `true` | Play the elevator sound on travel |
| `volume` | `0.4` | Sound volume, from 0 to 1 |
| `coordsCommand` | `'elevatorcoords'` | Command that copies your position; set to `false` to disable |

### Adding an elevator

```lua
{
    name = 'My Building',
    floors = {
        { button = 'R', label = 'Roof', description = 'Helipad', coords = vec4(0.0, 0.0, 0.0, 0.0) },
        { button = 'L', label = 'Lobby', description = 'Main Entrance', coords = vec4(0.0, 0.0, 0.0, 0.0), interact = vec3(0.0, 0.0, 0.0) },
    }
},
```

- `button` is the text on the keypad button. It's optional; without it, floors are numbered from the bottom.
- `coords` is where the player arrives. Use a `vec4` so the heading is set too.
- `interact` is where the button is. It's optional; without it, `coords` is used.
- List floors from top to bottom, so the panel numbers them correctly.

Stand where you want to arrive, face the right way, run `/elevatorcoords` and paste the result.

The example elevators use MLO interiors. Replace them with your own buildings.

## More scripts

Find more scripts from the same developer on the Tebex store.

## License

MIT
