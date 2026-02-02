# POOwar - Fortnite-like Battle Game

A turn-based combat game built with Ruby and Object-Oriented Programming (OOP). Fight against enemies and be the last one standing!

## Table of Contents

- [About](#about)
- [Installation](#installation)
- [How to Play](#how-to-play)
  - [Version 1.0 - Auto Battle](#version-10---auto-battle)
  - [Version 2.0 - Interactive Combat](#version-20---interactive-combat)
  - [Version 3.0 - Full Game](#version-30---full-game)
- [Project Structure](#project-structure)
- [Classes Overview](#classes-overview)
- [Game Mechanics](#game-mechanics)

## About

POOwar is a command-line battle game inspired by Fortnite, developed as a Ruby OOP exercise. The game progresses through three versions, each adding more complexity and features.

## Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd POOwar
```

2. Install dependencies:
```bash
bundle install
```

## How to Play

### Version 1.0 - Auto Battle

Watch an automated fight between two players: Josiane vs José.

```bash
ruby app.rb
```

**Features:**
- Two AI players with 10 HP each
- Automatic turn-based combat
- Random damage (1-6 per hit)
- Fight continues until one player dies

### Version 2.0 - Interactive Combat

Play as a human player against two enemies.

```bash
ruby app_2.rb
```

**Features:**
- Human player with 100 HP
- Weapon system (damage multiplier)
- Health pack searching
- Fight against Josiane and José

**Controls:**
| Key | Action |
|-----|--------|
| `a` | Search for a better weapon |
| `s` | Search for a health pack |
| `0` | Attack first enemy |
| `1` | Attack second enemy |

### Version 3.0 - Full Game

The complete experience with 10 enemies appearing progressively.

```bash
ruby app_3.rb
```

**Features:**
- 10 enemies total
- Enemies appear gradually (1-2 per turn)
- All Version 2.0 features
- Victory when all 10 enemies are eliminated

## Project Structure

```
POOwar/
├── lib/
│   ├── player.rb      # Player and HumanPlayer classes
│   └── game.rb        # Game class (orchestration)
├── app.rb             # Version 1.0 - Auto battle
├── app_2.rb           # Version 2.0 - Interactive (2 enemies)
├── app_3.rb           # Version 3.0 - Full game (10 enemies)
├── Gemfile            # Dependencies
├── PLAN_ACTION.md     # Development plan (French)
└── README.md          # This file
```

## Classes Overview

### Player
Base class for all players.

| Attribute | Type | Description |
|-----------|------|-------------|
| `name` | String | Player name |
| `life_points` | Integer | Health points (default: 10) |

| Method | Description |
|--------|-------------|
| `initialize(name)` | Creates player with 10 HP |
| `show_state` | Displays current HP |
| `gets_damage(amount)` | Reduces HP, announces death if <= 0 |
| `compute_damage` | Returns random damage (1-6) |
| `attacks(player)` | Attacks another player |

### HumanPlayer (inherits from Player)
Enhanced player class with special abilities.

| Attribute | Type | Description |
|-----------|------|-------------|
| `weapon_level` | Integer | Damage multiplier (default: 1) |

| Method | Description |
|--------|-------------|
| `initialize(name)` | Creates player with 100 HP |
| `compute_damage` | Returns `rand(1-6) * weapon_level` |
| `search_weapon` | Finds weapon (level 1-6), keeps if better |
| `search_health_pack` | Searches for healing (see mechanics) |

### Game
Manages the entire game state and flow.

| Attribute | Type | Description |
|-----------|------|-------------|
| `human_player` | HumanPlayer | The player |
| `enemies_in_sight` | Array | Visible enemies |
| `players_left` | Integer | Remaining enemies (default: 10) |

| Method | Description |
|--------|-------------|
| `kill_player(player)` | Removes defeated enemy |
| `is_still_ongoing?` | Checks if game continues |
| `show_players` | Displays game state |
| `menu` | Shows action menu |
| `menu_choice(choice)` | Executes player action |
| `enemies_attack` | All visible enemies attack |
| `new_players_in_sight` | Spawns new enemies |
| `game_end` | Displays end message |

## Game Mechanics

### Combat
- Damage is calculated by rolling a virtual dice (1-6)
- HumanPlayer damage = dice × weapon_level
- A player dies when HP reaches 0 or below

### Health Pack Search
| Dice Roll | Result |
|-----------|--------|
| 1 | Nothing found |
| 2-5 | +50 HP (max 100) |
| 6 | +80 HP (max 100) |

### Weapon Search
- Finds a weapon with level 1-6
- Keeps it only if better than current weapon

### Enemy Spawning (Version 3.0)
| Dice Roll | Enemies Appearing |
|-----------|-------------------|
| 1 | None |
| 2-4 | 1 new enemy |
| 5-6 | 2 new enemies |

---

**Good luck, survivor!**
