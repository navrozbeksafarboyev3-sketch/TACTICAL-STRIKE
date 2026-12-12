# TACTICAL-STRIKE / BlockCraft 2D

This repository now includes a browser-playable **2D side-view Minecraft-inspired sandbox prototype** built with HTML5 Canvas, CSS and vanilla JavaScript.

## Play the 2D game
Open [index.html](index.html) in a modern browser. It runs without Godot, external libraries or a server. To publish it, enable GitHub Pages for the repository and use the root folder of the selected branch.

## BlockCraft 2D features
- Side-view pixel-style world with procedurally generated terrain
- Grass, dirt, stone, wood, leaves and sand blocks
- Player movement, jumping and collision
- Mine and place blocks, inventory and hotbar
- Browser local-storage save
- Responsive layout and basic touch controls

## Controls
- A / D or Left / Right: move
- Space / W / Up: jump
- Left mouse button: mine
- Right mouse button: place selected block
- 1–6: choose hotbar block
- Save button: save the current world

More detailed notes: [README-2D-MINECRAFT.md](README-2D-MINECRAFT.md).

## Original Godot prototype
The original TACTICAL-STRIKE Godot 4 starter files remain in the repository under `project.godot`, `scenes/` and `scripts/`. The new browser game is independent and does not require Godot.

## Status
This is a small playable prototype, not a complete Minecraft clone. Crafting, enemies, caves, audio, mobile-friendly block placement gestures and multiplayer are future improvements.
