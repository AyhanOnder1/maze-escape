# Maze Escape

A 2D puzzle game made in Godot 4.3 with GDScript. Find the key and reach the exit of each maze before the timer runs out.

**1st place, Game Development & Design, ASEF Albania 2025**

- Play the game: https://ayhanonder.itch.io/maze-escape
- Gameplay video: https://www.youtube.com/watch?v=igoRJa3CND4

![Screenshot](screenshots/main-menu.png)
![Screenshot](screenshots/level1.png)
![Screenshot](screenshots/level3.png)

## How to play

- **Move:** arrow keys or WASD (on-screen arrows on a phone)
- **Pause:** Esc or Space
- **Score:** coins give 10 points, gems give 50
- **Levels:** three mazes, with 30, 45 and 60 seconds

## Where to look in the code

| File | What it does |
|---|---|
| `Scripts/player.gd` | Movement one tile at a time, with a wall check before each step |
| `Scripts/level_2.gd`, `Scripts/level_3.gd` | Timer, key pickup and unlocking the exit |
| `Scripts/coin.gd`, `Scripts/big_coin.gd`, `Scripts/hudscore.gd` | Collecting points and updating the score |
| `Scripts/control_2.gd` | Final score screen and sending the score to the leaderboard |

The Level 1 script is stored inside `Scenes/Level1.tscn`.

## About this repository

All the files of the game are here (code, scenes, images and sounds), except the private leaderboard key. It was removed so players cannot cheat on scores.

The project opens in Godot 4.3, but the leaderboard does not work without the key. To play the game, use the itch.io link above.

This project was recovered from the exported game with GDRE Tools, so the original code comments are missing.

## Credits

- Game by Ayhan Onder
- Some tutorial channels used during the development:
  - https://www.youtube.com/@Brackeys
  - https://www.youtube.com/@NetNinja
- Leaderboard plugin: [SilentWolf](https://silentwolf.com)
- Images and audio: from the internet and AI tools 
