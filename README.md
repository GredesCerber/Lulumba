<p align="right"><b>English</b> | <a href="README.ru.md">Русский</a></p>

# Lulumba

**A small top-down pixel game: enemies keep coming, the knight strikes the nearest one by himself, you keep him alive and pick up gold.**

An early learning prototype in Godot, kept as it was: one level, no ending.

## What works

- Move with **WASD**; the sword attacks the closest enemy in range on its own.
- Enemies appear just outside the screen and walk towards you.
- A health bar, a short pause between hits, and an end screen with restart.
- About half of the enemies drop a coin; the counter shows your gold.

## Run it

Open `project.godot` in [Godot](https://godotengine.org/download) 4.5 and press F5.

## What is interesting inside

Health, damage and loot are separate small components (`scripts/components`), so a new enemy is put together from ready parts instead of copied code.

## Limits

- Gold cannot be spent yet: the shop is only scenery.
- The sprites and the font come from third-party packs, so the repository has no open licence.
