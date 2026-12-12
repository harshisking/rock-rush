# Rock Rush

> The audience thinks your music sucks. Dodge everything they throw at you.

A top-down pixel-art dodge game made with **Godot 4** for **MFG Gambler's Jam**.
Theme: **Cranked to 11**.

**[▶ Play it on itch.io](https://hyphen28.itch.io/rock-rush)**

## About

You're a struggling rockstar on stage. The crowd below is not impressed, and they've brought tomatoes, drumsticks, and (somehow) poison.

Pick a volume on the knob, survive the set, and dodge everything flying at you. Each level is faster and nastier than the last.

*10\* levels, that's all\* it takes to win\* the game. \*Terms and conditions apply.*

## Controls

| Action | Keys |
|---|---|
| Move | `WASD` or arrow keys |
| Change level (menu) | `Left` / `Right` |

## How to play

- Pick a level (1 to 10) on the volume knob. Nothing is locked, so you can start anywhere.
- Survive until the timer runs out to clear the level.
- You have **3 hearts** per level. Lose them all and it's game over.
- Higher levels mean faster hazards and more of them.

| Hazard | What it does | Appears from |
|---|---|---|
| Tomato | Costs 1 heart | Level 1 |
| Drumstick | Costs 1 heart, flies faster | Level 4 |
| Poison bottle | Halves your speed for a few seconds | Level 7 |

<details>
<summary>Spoiler: the twist</summary>

The knob only goes to 10... or does it? Clear level 10 and the game doesn't send you back to the menu.

</details>

## Run it from source

1. Install [Godot 4.x](https://godotengine.org/download) (we used **[v4.7.2]**).
2. Clone the repo:
   ```bash
   git clone https://github.com/harshisking/rock-rush.git
   ```
3. Open Godot, click **Import**, and select `project.godot`.
4. Press **F5**. The game starts on the level select screen.

> The project uses the **Compatibility** renderer so it can run in the browser.

### Exporting for the web

- Use the **Web** export preset with **Thread Support off** and **Export With Debug off**.
- Name the main file `index.html`, and zip the *contents* of the export folder for itch.io.

## Project structure

```
scenes/   .tscn scenes and their .gd scripts, kept side by side
art/      sprites, UI art, backgrounds
audio/    music and sound effects
```

Three autoloads (singletons) hold the game together:

| Autoload | Job |
|---|---|
| `GameState` | Level, timer, lives, score, difficulty numbers, and the signals other scripts listen to |
| `Flow` | Decides what happens when a level ends: next screen, level select, game over, or win |
| `AudioManager` | Plays sound effects by name and handles the music |

Hazards share one base script, and each type (tomato, drumstick, poison) is its own scene with its own speed factor.

## Team

| Who | What they did |
|---|---|
| **Harsh(hyphen28)** | Player, hazards, game state and level flow, audio system |
| **Nikunj** | Stage, hazard spawner, HUD, menus and screens |
| **Anshuman** | Pixel art |

## Credits

- Music: [Upbeat Energetic Rock by Kulakovka](https://pixabay.com/music/rock-upbeat-energetic-rock-614902/)
- Built with [Godot Engine](https://godotengine.org)


## License

Code is released under the [MIT License](LICENSE).